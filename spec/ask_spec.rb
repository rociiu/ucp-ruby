# frozen_string_literal: true

RSpec.describe "Ask" do
  it "continues an Ask conversation with the business-issued identifier" do
    expect(UCP::Specification.manifest["operations"]["ask_business"]).to eq(%w[paths /ask post])
    response = UCP::Models::AskResponse.new(ucp: { version: UCP::SPEC_VERSION }, answer: { plain: "Yes" },
                                            conversation: { id: "c1", expires_at: "2026-12-13T12:00:00Z" })
    expect(UCP::Validation.validate(response, schema: "AskResponse")).to be_valid
    expect(response.ucp).to be_a(UCP::Models::ResponseAskSchema)
    request = UCP::Models::AskRequest.new(query: "Which sizes?", conversation: response.conversation, ids: ["sku1"])
    expect(UCP::Validation.validate(request, schema: "AskRequest")).to be_valid
    expect(UCP::Models::AskRequest.from_json(request.to_json).conversation.id).to eq("c1")
  end

  it "requires a question, a conversation ID when present and a plain answer" do
    expect(UCP::Validation.validate({}, schema: "AskRequest")).not_to be_valid
    expect(UCP::Validation.validate({ query: "Sizes?", conversation: {} }, schema: "AskRequest")).not_to be_valid
    payload = { ucp: { version: UCP::SPEC_VERSION }, answer: { markdown: "**Yes**" } }
    expect(UCP::Validation.validate(payload, schema: "AskResponse")).not_to be_valid
  end
end
