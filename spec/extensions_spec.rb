# frozen_string_literal: true

RSpec.describe UCP::Extensions do
  it "checks exact DNS labels before using schema names" do
    described_class.authorize!("com.example.cart", "https://example.com/a")
    %w[http://example.com https://example.co https://127.0.0.1 https://localhost %].each do |url|
      expect { described_class.authorize!("com.example.cart", url) }.to raise_error(UCP::UnsupportedCapabilityError)
    end
  end

  it "authenticates a reviewed extension before registration and rejects unsupported active extensions" do
    http = instance_double(UCP::HTTP)
    name = "com.example.club"
    url = "https://example.com/club"
    registry = described_class::Registry.new
    expect { registry.validate!({}, capabilities: { name => {} }) }.to raise_error(UCP::UnsupportedCapabilityError)
    body = JSON.generate(name: name, type: "object")
    allow(http).to receive(:call).with(method: "GET", url: url).and_return(UCP::HTTP::Response.new(200, {}, body))
    expect { registry.register_from(name: name, url: url, sha256: "a" * 64, http: http) }
      .to raise_error(UCP::ConfigurationError)
    registry.register_from(name: name, url: url, sha256: Digest::SHA256.hexdigest(body), http: http)
    registry.validate!({}, capabilities: { name => {} })
    expect { registry.register(name: name, schema: { name: "com.other.club" }) }.to raise_error(UCP::ConfigurationError)
  end

  it "selects an allOf overlay by its root capability" do
    registry = described_class::Registry.new
    root = "dev.ucp.shopping.checkout"
    registry.register(name: "com.example.club", schema: { "$defs" => { root => { allOf: [{ required: ["club"] }] } } })
    active = { "com.example.club" => {} }
    registry.validate!(nil, capabilities: active, root: root)
    expect { registry.validate!(nil, capabilities: active, root: "other") }.to raise_error(UCP::UnsupportedCapabilityError)
    registry.validate!({ club: 1 }, capabilities: active, root: root)
    expect { registry.validate!({}, capabilities: active, root: root) }.to raise_error(UCP::ValidationError)
    expect { registry.validate!({}, capabilities: active, root: "other") }.to raise_error(UCP::UnsupportedCapabilityError)
  end

  it "applies negotiated overlays without executing or loading schema references" do
    registry = described_class::Registry.new
    name = "com.example.reward"
    expect { registry.register(name: name, schema: { allOf: [{ "$ref" => "file:///private" }] }) }
      .to raise_error(UCP::ConfigurationError)
    registry.register(name: name, schema: { properties: { name => { type: "integer" } }, required: [name] })
    expect(registry.requirements).to eq(name => {})
    active = { name => {} }
    registry.validate!({ name => 2, "org.other.extra" => true }, capabilities: active)
    expect { registry.validate!({ name => 1 }, capabilities: {}) }.to raise_error(UCP::UnsupportedCapabilityError)
    expect { registry.validate!({ name => "bad" }, capabilities: active) }.to raise_error(UCP::ValidationError)
  end
end
