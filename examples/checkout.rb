# frozen_string_literal: true

require "ucp"

request = UCP::Models::CheckoutCreateRequest.new(
  line_items: [{ item: { id: "sku_1" }, quantity: 1 }]
)
UCP::Validation.validate!(request, schema: "CheckoutCreateRequest")
puts request.line_items.first.item.id
puts request.to_json
