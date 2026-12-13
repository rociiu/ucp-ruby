# frozen_string_literal: true

require "stringio"
require_relative "../examples/merchant/app"

RSpec.describe Demo::App do
  let(:endpoint) { "https://demo.example" }
  let(:platform) { described_class.profile(endpoint) }
  let(:app) { described_class.new(endpoint: endpoint, platform: ->(_) { platform }) }
  let(:client) do
    adapter = lambda do |method:, url:, headers:, body: nil|
      env = { "REQUEST_METHOD" => method, "PATH_INFO" => URI(url).path, "rack.input" => StringIO.new(body.to_s) }
      headers.each { |key, value| env["HTTP_#{key.upcase.tr('-', '_')}"] = value }
      status, fields, parts = app.call(env)
      UCP::HTTP::Response.new(status, fields, parts.join)
    end
    UCP::Client.new(business_url: endpoint, platform_profile_url: "https://agent.example/profile",
                    platform: platform, http: adapter)
  end

  it "runs a cart through repeated conversion, checkout and order retrieval" do
    item = client.call(:get_product, payload: { id: "mug" }).product.variants.first.id
    cart = client.cart.create({ line_items: [{ item: { id: item }, quantity: 2 }] })
    payload = { cart_id: cart.id, line_items: [] }
    checkout = client.checkout.create(payload)
    expect(client.checkout.create(payload).id).to eq(checkout.id)
    completed = client.checkout.complete(checkout.id, { payment: { instruments: [] } })
    order = client.call(:get_order, id: completed.order.id)
    expect(order.checkout_id).to eq(checkout.id)
    expect(order.line_items.first.quantity.fetch("total")).to eq(2)
  end

  it "handles reuse of idempotency keys without executing a conflicting mutation" do
    payload = { line_items: [{ item: { id: "sku_1" }, quantity: 1 }] }
    key = SecureRandom.uuid
    first = client.checkout.create(payload, idempotency_key: key)
    expect(client.checkout.create(payload, idempotency_key: key)).to eq(first)
    payload[:line_items].first[:quantity] = 2
    expect { client.checkout.create(payload, idempotency_key: key) }.to raise_error(UCP::ProtocolError) do |error|
      expect(error.status).to eq(409)
    end
  end
end
