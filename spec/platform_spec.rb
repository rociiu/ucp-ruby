# frozen_string_literal: true

RSpec.describe "Conformance platform profile" do
  it "validates the official shopping agent and retains the order webhook configuration" do
    template = File.read("spec/fixtures/contracts/platform.json.in")
    json = template.gsub("{ucp_version}", UCP::SPEC_VERSION).gsub("{webhook_port}", "8080")
    profile = UCP::Models::ProfilePlatformSchema.from_json(json)
    expect(UCP::Validation.validate(profile, schema: "ProfilePlatformSchema").errors).to be_empty
    expect(JSON.parse(profile.to_json)).to eq(JSON.parse(json))
    order = profile.ucp.capabilities.fetch("dev.ucp.shopping.order").first
    expect(order.dig("config", "webhook_url")).to eq("http://localhost:8080/webhooks/partners/test_partner/events/order")
  end
end
