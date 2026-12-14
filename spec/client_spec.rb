# frozen_string_literal: true

RSpec.describe UCP::Client do
  let(:url) { "https://merchant.example" }
  let(:http) { instance_double(UCP::HTTP) }
  let(:client) { described_class.new(business_url: url, platform_profile_url: "https://agent.example", http: http) }
  let(:checkout) { JSON.parse(File.read("spec/fixtures/js.json")).fetch("Checkout") }

  def profile(platform)
    entry = { version: UCP::SPEC_VERSION, schema: "https://ucp.dev/schemas/shopping/checkout.json",
              spec: "https://ucp.dev/specification/checkout" }
    service = entry.merge(transport: "rest")
    service[:endpoint] = "#{url}/api" unless platform
    { ucp: { version: UCP::SPEC_VERSION, services: { "dev.ucp.shopping" => [service] },
             capabilities: { "dev.ucp.shopping.checkout" => [entry] }, payment_handlers: {} } }
  end

  it "rejects an unregistered extension before sending a bodyless cancellation" do
    platform = profile(true)
    business = profile(false)
    [platform, business].each do |document|
      document[:ucp][:capabilities]["com.example.club"] = [
        { version: UCP::SPEC_VERSION, extends: "dev.ucp.shopping.checkout",
          spec: "https://example.com/spec", schema: "https://example.com/club" }
      ]
    end
    caller = described_class.new(business_url: url, platform_profile_url: "https://agent.example",
                                 platform: platform, http: http)
    expect(http).to receive(:call).once.with(method: "GET", url: "#{url}/.well-known/ucp", headers: {})
                                  .and_return(UCP::HTTP::Response.new(200, {}, JSON.generate(business)))
    expect { caller.checkout.cancel("chk_123") }.to raise_error(UCP::UnsupportedCapabilityError)
  end

  it "uses discovered routes, caches both profiles and shares no request state" do
    allow(http).to receive(:call) do |args|
      data = case args[:url]
             when "https://agent.example" then profile(true)
             when "#{url}/.well-known/ucp" then profile(false)
             when "#{url}/api/checkout-sessions/chk_123" then checkout
             else raise "unexpected destination"
             end
      UCP::HTTP::Response.new(200, { "content-type" => "application/json" }, JSON.generate(data))
    end
    expect(client.capabilities.keys).to eq(["dev.ucp.shopping.checkout"])
    threads = Array.new(4) { Thread.new { client.checkout.get("chk_123").id } }
    expect(threads.map(&:value)).to eq(["chk_123"] * 4)
    expect { client.cart.get("absent") }.to raise_error(UCP::UnsupportedCapabilityError)
    expect { client.checkout.create({ cart_id: "cart1", line_items: [] }) }.to raise_error(UCP::UnsupportedCapabilityError)
    checkout["ucp"]["capabilities"] = { "dev.ucp.shopping.checkout" => [{ "version" => "2026-01-01" }] }
    expect { client.checkout.get("chk_123") }.to raise_error(UCP::UnsupportedCapabilityError)
    expect(client.inspect).not_to include(url)
  end

  it "limits structured logs to operation names, outcomes and exception classes" do
    events = []
    logger = double("logger")
    allow(logger).to receive(:info) { |entry| events << entry }
    logged = described_class.new(business_url: url, platform: profile(true), logger: logger,
                                 platform_profile_url: "https://agent.example", http: http)
    allow(http).to receive(:call).and_return(UCP::HTTP::Response.new(200, {}, JSON.generate(profile(false))))
    expect { logged.cart.get("private-id") }.to raise_error(UCP::UnsupportedCapabilityError)
    expect(events).to eq([{ operation: "get_cart", outcome: "started" },
                          { operation: "get_cart", outcome: "failed", error: "UCP::UnsupportedCapabilityError" }])
  end

  it "keeps mutation operations explicit" do
    expect(client).to receive(:call).with("create_checkout", payload: {}, idempotency_key: nil)
    expect(client).to receive(:call).with("update_cart", id: "a", payload: {}, idempotency_key: nil)
    expect(client).to receive(:call).with("cancel_cart", id: "b", idempotency_key: "cancel")
    expect(client).to receive(:call).with(:complete_checkout, id: "c", payload: {}, idempotency_key: nil)
    client.checkout.create({})
    client.cart.update("a", {})
    client.cart.cancel("b", idempotency_key: "cancel")
    client.checkout.complete("c", {})
  end
end
