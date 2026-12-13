# frozen_string_literal: true

require_relative "app"

endpoint = "http://127.0.0.1:#{Integer(ENV.fetch('PORT', '9292'))}"
client = UCP::Client.new(business_url: endpoint, platform_profile_url: "https://agent.example/profile",
                         platform: Demo::App.profile(endpoint), http: UCP::HTTP.new(local: true))
product = client.call(:search_catalog, payload: { query: "mug" }).products.first
item = product.variants.first.id
cart = client.cart.create({ line_items: [{ item: { id: item }, quantity: 1 }] })
checkout = client.checkout.create({ cart_id: cart.id, line_items: [] })
completed = client.checkout.complete(checkout.id, { payment: { instruments: [] } })
order = client.call(:get_order, id: completed.order.id)
puts "Simulated #{order.id} for #{order.currency} #{order.totals.last.fetch('amount')} minor units"
