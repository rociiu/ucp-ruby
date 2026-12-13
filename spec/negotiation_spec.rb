# frozen_string_literal: true

RSpec.describe UCP::Negotiation do
  let(:version) { UCP::SPEC_VERSION }
  let(:entry) { { version: version } }
  let(:profile) do
    { ucp: { version: version, capabilities: {
      root: [{ version: "2025-01-01" }, entry], child: [entry.merge(extends: %w[root missing])],
      orphan: [entry.merge(extends: "parent")], parent: [entry.merge(extends: "missing")],
      stale: [entry]
    }, services: { shopping: [entry.merge(transport: "rest")] }, payment_handlers: { pay: [entry] } } }
  end

  it "selects the highest shared exact version then prunes transitively" do
    client = UCP::Wire.copy(profile)
    client.dig("ucp", "capabilities", "stale").first["version"] = "2025-01-01"
    client.dig("ucp", "services", "shopping").first["transport"] = "mcp"
    result = described_class.resolve(platform: client, business: profile)
    expect(result.capabilities.keys).to eq(%w[root child])
    expect(result.capabilities.dig("root", "version")).to eq(version)
    expect(result.extensions.keys).to eq(["child"])
    expect(result.payment_handlers.keys).to eq(["pay"])
    expect(result.services).to be_empty
    expect(result.inspect).not_to include("pay")
  end

  it "applies inclusive ranges after selection without downgrading" do
    requirements = { child: { capabilities: { root: { min: "2025-01-01", max: "2025-12-31" } } },
                     stale: { protocol: { min: version, max: version } } }
    result = described_class.resolve(platform: profile, business: profile, requirements: requirements)
    expect(result.capabilities.keys).to eq(%w[root stale])
    expect(result.services.keys).to eq(["shopping"])
    expect { described_class.resolve(platform: { ucp: { version: "2025-01-01" } }, business: profile) }
      .to raise_error(UCP::UnsupportedVersionError)
  end
end
