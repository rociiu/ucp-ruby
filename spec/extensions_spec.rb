# frozen_string_literal: true

RSpec.describe UCP::Extensions do
  it "checks exact DNS labels before using schema names" do
    described_class.authorize!("com.example.cart", "https://example.com/a")
    %w[http://example.com https://example.co https://127.0.0.1 https://localhost %].each do |url|
      expect { described_class.authorize!("com.example.cart", url) }.to raise_error(UCP::UnsupportedCapabilityError)
    end
  end

  it "selects an allOf overlay by its root capability" do
    registry = described_class::Registry.new
    root = "dev.ucp.shopping.checkout"
    registry.register(name: "com.example.club", schema: { "$defs" => { root => { allOf: [{ required: ["club"] }] } } })
    active = { "com.example.club" => {} }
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
