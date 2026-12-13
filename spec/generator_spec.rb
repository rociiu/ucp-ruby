# frozen_string_literal: true

require_relative "../tools/generator"

RSpec.describe Generator do
  def generate(properties)
    document = { "components" => { "schemas" => { "Node" => { "type" => "object", "properties" => properties } } } }
    described_class.new(document, "test").files
  end

  it "projects recursive edges without flattening alternative schemas" do
    edge = { "$ref" => "#/components/schemas/Node" }
    properties = { "children" => { "type" => "array", "items" => edge },
                   "class" => { "oneOf" => [edge, { "type" => "string" }] },
                   "next" => { "allOf" => [edge] }, "choice" => { "anyOf" => [edge] } }
    files = generate(properties)
    expect(files).to eq(generate(properties.to_a.reverse.to_h))
    expect(files.fetch("sig/models.rbs")).to include("::Array[Node]", "field_class", "field_next",
                                                     "choice: () -> (untyped)?")
  end

  it "fails on ambiguous accessors, unsafe names and unresolved refs" do
    expect { generate("a-b" => {}, "a_b" => {}) }.to raise_error(/Collision/)
    expect { generate("a;exit" => {}) }.to raise_error(/Unsafe/)
    expect { generate("a" => { "$ref" => "https://example.org" }) }.to raise_error(KeyError)
  end
end
