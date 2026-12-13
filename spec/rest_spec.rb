# frozen_string_literal: true

RSpec.describe UCP::Transports::REST do
  let(:http) { instance_double(UCP::HTTP) }
  let(:endpoint) { "https://shop.example/v1" }
  let(:rest) { described_class.new(profile_url: "https://agent.example/profile", http: http, retries: 1) }
  let(:fixtures) { JSON.parse(File.read("spec/fixtures/js.json")) }
  let(:create) { UCP::Operation.new(:create_checkout) }
  let(:get) { UCP::Operation.new(:get_checkout) }

  def response(status, data)
    UCP::HTTP::Response.new(status, { "content-type" => "application/json; charset=utf-8" }, JSON.generate(data))
  end

  it "maps every REST operation but excludes the webhook" do
    entries = UCP::Operation::INDEX.select { |_, entry| entry.first == "paths" }
    expect(entries.size).to eq(16)
    entries.each_key do |name|
      operation = UCP::Operation.new(name)
      expect(operation.response_schema(200) || operation.response_schema(201)).not_to be_nil
    end
    expect { UCP::Operation.new(:order_event_webhook) }.to raise_error(UCP::UnsupportedCapabilityError)
    expect { get.url(endpoint, "..") }.to raise_error(UCP::ConfigurationError)
    expect { get.url(endpoint, nil) }.to raise_error(UCP::ConfigurationError)
    expect(get.url(endpoint, "a/b c")).to eq("#{endpoint}/checkout-sessions/a%2Fb%20c")
  end

  it "validates both directions and advertises the platform" do
    expect(http).to receive(:call) do |args|
      expect(args[:method]).to eq("POST")
      expect(args[:headers]).to include("UCP-Agent" => 'profile="https://agent.example/profile"',
                                        "Request-Id" => a_kind_of(String), "Idempotency-Key" => "test")
      expect(JSON.parse(args[:body])).to eq(fixtures["CheckoutCreateRequest"])
      response(201, fixtures["Checkout"])
    end
    result = rest.call(create, endpoint: endpoint, payload: fixtures["CheckoutCreateRequest"], idempotency_key: "test")
    expect(result).to be_a(UCP::Models::Checkout)
    expect { rest.call(create, endpoint: endpoint, payload: {}) }.to raise_error(UCP::ValidationError)
    expect(rest.inspect).not_to include("agent.example")
  end

  it "rejects JSON-shaped HTML responses" do
    allow(http).to receive(:call).and_return(UCP::HTTP::Response.new(200, { "content-type" => "text/html" }, "{}"))
    expect { rest.call(get, endpoint: endpoint, id: "id") }.to raise_error(UCP::ProtocolError) do |error|
      expect(error.code).to eq("invalid_content_type")
    end
  end

  it "retries reads once and never replays a write" do
    expect(http).to receive(:call).exactly(3).times.and_raise(UCP::TransportError)
    expect { rest.call(get, endpoint: endpoint, id: "id") }.to raise_error(UCP::TransportError)
    expect { rest.call(create, endpoint: endpoint, payload: fixtures["CheckoutCreateRequest"]) }
      .to raise_error(UCP::TransportError)
  end

  it "distinguishes transport authentication, business errors and broken responses" do
    malformed = UCP::HTTP::Response.new(200, { "content-type" => "application/json" }, "{")
    allow(http).to receive(:call).and_return(response(401, {}), response(400, { code: "invalid_request" }),
                                             response(200, []), response(200, {}),
                                             malformed)
    request = -> { rest.call(get, endpoint: endpoint, id: "id") }
    expect(&request).to raise_error(UCP::AuthenticationError)
    expect(&request).to raise_error(UCP::ProtocolError) do |e|
      expect([e.status, e.code]).to eq([400, "invalid_request"])
      expect(e.request_id).not_to be_nil
    end
    expect(&request).to raise_error(UCP::ProtocolError)
    expect(&request).to raise_error(UCP::ValidationError)
    expect(&request).to raise_error(UCP::ProtocolError)
  end
end
