# frozen_string_literal: true

RSpec.describe "Discriminated unions" do
  it "projects known media and retains unknown media extensions" do
    media = JSON.parse(File.read("spec/fixtures/python.json"))
    custom = { type: "hologram", url: "https://example.com/h", frame_rate: 60 }
    product = UCP::Models::Product.new(media: media.values + [custom])
    expect(product.media.map(&:class)).to eq(media.keys.map { |n| UCP::Models.const_get(n) } + [UCP::Models::MediaBase])
    expect(product.media.last.extra_properties).to include("frame_rate" => 60)
    expect(UCP::Models::Product.new(media: product.media)).to eq(product)
  end

  it "selects a known type even if the payload fails validation" do
    media = UCP::Models::Media.from_json('{"type":"image"}')
    expect(media.variant).to be_a(UCP::Models::MediaImage)
    expect(UCP::Validation.validate(media, schema: "Media")).not_to be_valid
    expect(UCP::Models::Media.new(type: 1).variant).to be_a(UCP::Models::Media)
    expect(UCP::Models::Media.new(nil).variant.value).to be_nil
  end

  it "dispatches nested fulfillment methods and open destinations" do
    data = { methods: [{ type: "pickup" }, { type: "locker", destinations: [{ type: "shipping_address" }] }] }
    methods = UCP::Models::Fulfillment.new(data).field_methods
    expect(methods.first).to be_a(UCP::Models::PickupMethod)
    expect(methods.last.destinations.first).to be_a(UCP::Models::ShippingDestination)
    create = UCP::Models::FulfillmentCreateRequest.new(methods: [{ type: "shipping" }])
    update = UCP::Models::FulfillmentUpdateRequest.new(methods: [{ type: "pickup" }])
    expect(create.field_methods.first).to be_a(UCP::Models::ShippingMethodCreateRequest)
    expect(update.field_methods.first).to be_a(UCP::Models::PickupMethodUpdateRequest)
  end

  it "distinguishes open providers from closed message alternatives" do
    expect(UCP::Models::Provider.new(type: "oauth2").variant).to be_a(UCP::Models::Oauth2Provider)
    expect(UCP::Models::Provider.new(type: "custom").variant).to be_a(UCP::Models::ProviderBase)
    messages = UCP::Models::Checkout.new(messages: [{ type: "error" }, { type: "future" }]).messages
    expect(messages.first).to be_a(UCP::Models::MessageError)
    expect(messages.last).to be_a(UCP::Models::Message)
    expect(UCP::Validation.validate(messages.last, schema: "Message")).not_to be_valid
  end
end
