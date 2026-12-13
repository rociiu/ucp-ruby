# frozen_string_literal: true

RSpec.describe UCP::Models::Link do
  let(:fields) { { type: "product", url: "https://example.org/sku1" } }

  it "exposes a linked resource ID from an Ask response" do
    response = UCP::Models::AskResponse.new(links: [fields.merge(id: "sku1")])
    link = described_class.from_json(response.links.first.to_json)
    expect(link.id).to eq("sku1")
    expect(link.extra_properties).to be_empty
    expect(UCP::Validation.validate(link, schema: "Link")).to be_valid
  end

  it "allows omission but rejects null and numeric IDs" do
    expect(UCP::Validation.validate(fields, schema: "Link")).to be_valid
    [nil, 42].each do |id|
      result = UCP::Validation.validate(fields.merge(id: id), schema: "Link")
      expect(result.errors.map(&:instance_pointer)).to eq(["/id"])
    end
  end
end
