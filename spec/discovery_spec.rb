# frozen_string_literal: true

RSpec.describe UCP::Discovery do
  let(:http) { instance_double(UCP::HTTP) }
  let(:origin) { "https://merchant.example" }
  let(:discovery) { described_class.new(http: http) }

  def profile(fields = {}, headers = {})
    ucp = { version: UCP::SPEC_VERSION, services: {}, payment_handlers: {} }.merge(fields)
    UCP::HTTP::Response.new(200, headers, JSON.generate(ucp: ucp))
  end

  it "caches validated documents and conditionally refreshes them" do
    first = profile({}, { "etag" => "v1", "last-modified" => "yesterday" })
    expect(http).to receive(:call).with(method: "GET", url: "#{origin}/.well-known/ucp", headers: {}).and_return(first)
    expect(http).to receive(:call).with(method: "GET", url: "#{origin}/.well-known/ucp",
                                        headers: { "If-None-Match" => "v1", "If-Modified-Since" => "yesterday" })
                                  .and_return(UCP::HTTP::Response.new(304, {}, ""))
    result = discovery.fetch(origin)
    expect(discovery.fetch(origin)).to equal(result)
    expect(discovery.fetch(origin, refresh: true)).to equal(result)
  end

  it "checks the advertised leaf and never mixes versions" do
    current = profile(version: "2026-09-01", supported_versions: { UCP::SPEC_VERSION => "#{origin}/prior" })
    allow(http).to receive(:call).and_return(current, profile, current, current)
    expect(discovery.fetch(origin).ucp.version).to eq(UCP::SPEC_VERSION)
    expect { discovery.fetch(origin, refresh: true) }.to raise_error(UCP::UnsupportedVersionError)
  end

  it "rejects malformed or invalid documents without caching them" do
    allow(http).to receive(:call).and_return(UCP::HTTP::Response.new(200, {}, "{"), profile(version: "bad"),
                                             profile({}, { "cache-control" => "no-store" }),
                                             profile(version: "2026-01-01"))
    2.times { expect { discovery.fetch(origin) }.to raise_error(UCP::DiscoveryError) }
    expect(discovery.platform(origin).ucp.version).to eq(UCP::SPEC_VERSION)
    expect { discovery.platform(origin) }.to raise_error(UCP::UnsupportedVersionError)
  end

  it "respects a shorter origin lifetime and retains validators on a 304" do
    now = 0
    client = described_class.new(http: http, clock: -> { now })
    headers = { "etag" => "x", "cache-control" => "public, max-age=10", "age" => "5" }
    expect(http).to receive(:call).with(hash_including(headers: {})).once.and_return(profile({}, headers))
    expect(http).to receive(:call).with(hash_including(headers: { "If-None-Match" => "x" })).twice
                                  .and_return(UCP::HTTP::Response.new(304, { "cache-control" => "no-cache" }, ""))
    client.fetch(origin)
    now += 5
    2.times { client.fetch(origin) }
  end

  it "keeps no-cache across a 304 until a new policy replaces it" do
    initial = profile({}, { "etag" => "x", "cache-control" => "no-cache" })
    unchanged = UCP::HTTP::Response.new(304, {}, "")
    cacheable = UCP::HTTP::Response.new(304, { "cache-control" => "max-age=30" }, "")
    expect(http).to receive(:call).with(hash_including(headers: {})).once.and_return(initial)
    expect(http).to receive(:call).with(hash_including(headers: { "If-None-Match" => "x" })).twice
                                  .and_return(unchanged, cacheable)
    first = discovery.fetch(origin)
    3.times { expect(discovery.fetch(origin)).to equal(first) }
  end

  it "bounds retained profiles" do
    cache = described_class::Cache.new(limit: 1)
    cache["a"] = 1
    cache["b"] = 2
    expect(cache["a"]).to be_nil
  end
end
