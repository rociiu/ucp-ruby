# frozen_string_literal: true

RSpec.describe UCP::Signatures::KeySet do
  let(:profile) { "https://merchant.example/.well-known/ucp" }
  let(:http) { instance_double(UCP::HTTP) }

  it "pins the JWKS source to a configured identity and expires removed keys" do
    url = "https://keys.example/merchant"
    now = 0
    set = described_class.new(profile_url: profile, jwks_url: url, http: http, clock: -> { now })
    expect(set.inspect).not_to include(url)
    expect { set.call("https://other.example") }.to raise_error(UCP::SignatureError)
    expect(http).to receive(:call).with(method: "GET", url: url).twice.and_return(
      UCP::HTTP::Response.new(200, {}, '{"keys":[{"kid":"old"}]}'),
      UCP::HTTP::Response.new(200, {}, '{"keys":[{"kid":"new"}]}')
    )
    expect(set.call(profile).first.fetch("kid")).to eq("old")
    expect(set.call(profile)).to be_frozen
    now += 60
    expect(set.call(profile).first.fetch("kid")).to eq("new")
  end

  it "fails closed for malformed and unavailable key sources" do
    expect { described_class.new(profile_url: "http://example.org") }.to raise_error(UCP::ConfigurationError)
    set = described_class.new(profile_url: profile, http: http)
    allow(http).to receive(:call).and_return(UCP::HTTP::Response.new(200, {}, "{"),
                                             UCP::HTTP::Response.new(200, {}, '{"keys":[null]}'))
    2.times { expect { set.call(profile) }.to raise_error(UCP::SignatureError) }
  end
end
