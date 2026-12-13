# frozen_string_literal: true

RSpec.describe UCP do
  let(:checkout) { UCP::Models::Checkout }
  it "preserves absence, null, extensions and arbitrary integers" do
    data = { "x.y" => [2**80, false, 1.25], "id" => nil }
    model = checkout.from_h(data)
    expect(model.extra_properties).to eq(data.except("id"))
    expect(JSON.parse(model.to_json)).to eq(data)
    expect(model).not_to eq(checkout.from_h(model.extra_properties))
    expect(model.to_h).to have_key("id")
    expect(checkout.new.to_h).to eq({})
    expect(checkout.new.to_h).not_to have_key("id")
  end

  it "isolates input, nested objects and exported hashes" do
    sku = String.new("sku")
    request = UCP::Models::CheckoutCreateRequest.new(line_items: [{ item: { id: sku }, quantity: 1 }])
    sku.clear
    request.to_h["line_items"].clear
    item = request.line_items.first.item
    expect(item.id).to eq("sku")
    expect(UCP::Models::LineItemCreateRequest.new(item: item).item).to eq(item)
    expect(item.inspect).not_to include("sku")
  end

  it "preserves scalar components and wire casing" do
    expect(UCP::Models::Amount.from_json("123").value).to eq(123)
    expect(UCP::Models::A2aMessageMessage.new(message_id: "x").to_h).to eq("messageId" => "x")
  end

  it "rejects ambiguous, non-JSON and overdeep inputs" do
    expect { checkout.from_json("null") }.to raise_error(TypeError)
    expect { UCP::Models::A2aMessageMessage.new(message_id: 1, messageId: 2) }.to raise_error(ArgumentError)
    expect { checkout.from_json("/*comment*/{}") }.to raise_error(JSON::ParserError)
    expect { checkout.from_json("{") }.to raise_error(JSON::ParserError)
    expect { checkout.from_json('{"a":1,"a":2}') }.to raise_error(JSON::ParserError)
    expect { checkout.from_json(("[" * 102) + ("]" * 102)) }.to raise_error(JSON::NestingError)
    expect { checkout.from_h("id" => 1, id: 2) }.to raise_error(ArgumentError)
    expect { checkout.new(id: Object.new) }.to raise_error(TypeError)
    expect { checkout.new(id: Float::INFINITY) }.to raise_error(TypeError)
    expect { checkout.from_h(1 => "x") }.to raise_error(TypeError)
    expect { checkout.new({ id: 1 }, id: 2) }.to raise_error(ArgumentError)
    cyclic = {}
    cyclic["self"] = cyclic
    expect { checkout.from_h(cyclic) }.to raise_error(JSON::NestingError)
  end

  it "reports nested violations without echoing values" do
    payload = { line_items: [{ item: { id: "secret" }, quantity: 0 }] }
    validate = -> { UCP::Validation.validate!(payload, schema: "CheckoutCreateRequest") }
    expect(&validate).to raise_error(UCP::ValidationError) do |e|
      failure = e.errors.first
      expect(failure.instance_pointer).to eq("/line_items/0/quantity")
      expect(failure.schema_pointer).to end_with("/properties/quantity")
      expect(failure.constraint).to eq("minimum")
      expect(e.inspect).not_to include("secret")
    end
  end

  it "applies conditional, dependent, closed and format constraints" do
    expect(UCP::Validation.validate([{ type: "discount", amount: 1 }], schema: "Totals")).not_to be_valid
    expect(UCP::Validation.validate({ opens: "12:00" },
                                    schema: "DailyHour").errors.map(&:constraint)).to include("dependentRequired")
    expect(UCP::Validation.validate({ evil: true }, schema: "RequestConstraints")).not_to be_valid
    expect(UCP::Validation.validate({ type: "image", url: "bad" }, schema: "MediaImage")).not_to be_valid
    expect(UCP::Validation.validate!(9_007_199_254_740_991, schema: "Amount")).to be_valid
    expect(UCP::Validation.validate(9_007_199_254_740_992, schema: "Amount")).not_to be_valid
  end

  it "uses only pinned components and explicit versions" do
    expect(UCP::Specification.check!(UCP::Specification.metadata["version"])).to be(true)
    expect { UCP::Specification.check!("draft") }.to raise_error(UCP::UnsupportedVersionError)
    expect { UCP::Validation.validate({}, schema: "https://localhost/evil") }.to raise_error(UCP::UnknownSchemaError)
    expect(UCP::Specification.manifest["operations"]["create_checkout"]).to eq(%w[paths /checkout-sessions post])
  end

  it "isolates concurrent results" do
    threads = 8.times.map do |i|
      Thread.new { UCP::Validation.validate(i, schema: "Amount").valid? && checkout.new(id: i.to_s).id }
    end
    expect(threads.map(&:value)).to eq((0..7).map(&:to_s))
  end
end

RSpec.describe "Schema patterns" do
  it "matches the entire value even with embedded line breaks" do
    expect(UCP::Validation.validate("bad\n2026-08-25", schema: "Version")).not_to be_valid
    expect(UCP::Validation.validate("2026-08-25\n", schema: "Version")).not_to be_valid
  end
end
