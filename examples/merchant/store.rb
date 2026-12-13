# frozen_string_literal: true

module Demo
  class Failure < StandardError; end

  class Closed < Failure; end
  class BatchLimit < Failure; end

  class Catalog
    def initialize
      @stock = 12
    end

    def product
      price = { amount: 1500, currency: "USD" }
      variant = { id: "sku_1", title: "Blue mug", description: { plain: "Stoneware" }, price: price }
      { id: "mug", title: "Mug", description: { plain: "Stoneware" }, price_range: { min: price, max: price },
        variants: [variant] }
    end

    def lookup(operation, payload)
      case operation
      when "get_product"
        raise Failure unless %w[mug sku_1].include?(payload["id"])

        { product: product }
      when "lookup_catalog"
        lookup_ids(payload.fetch("ids"))
      when "search_catalog"
        { products: "blue mug".include?(payload["query"].to_s.downcase) ? [product] : [] }
      end
    end

    def lookup_ids(ids)
      raise BatchLimit if ids.length > 25

      inputs = (ids & %w[mug sku_1]).map { |id| { id: id, match: id == "mug" ? "featured" : "exact" } }
      item = product
      item[:variants].first[:inputs] = inputs
      { products: inputs.empty? ? [] : [item] }
    end

    def quote(rows)
      raise Failure if rows.empty? || rows.sum { |row| row.fetch("quantity") } > @stock

      rows.map.with_index do |row, index|
        raise Failure unless row.dig("item", "id") == "sku_1"

        count = row.fetch("quantity")
        item = { id: "sku_1", title: "Blue mug", price: 1500 }
        { id: "li_#{index}", item: item, quantity: count, totals: [{ type: "total", amount: count * item[:price] }] }
      end
    end

    def reserve(lines)
      count = lines.sum { |line| line[:quantity] }
      raise Failure if count > @stock

      @stock -= count
    end
  end

  class Store
    def initialize(catalog: Catalog.new)
      @catalog = catalog
      @sessions = {}
      @orders = {}
      @converted = {}
      @sequence = 0
    end

    def execute(operation, id, payload)
      return @catalog.lookup(operation, payload) if operation.include?("catalog") || operation == "get_product"
      return @orders.fetch(id) if operation == "get_order"

      return convert(payload) if operation == "create_checkout" && payload["cart_id"]

      change(operation, id, payload)
    end

    def hydrate(payload)
      source = @sessions.fetch(["cart", payload.fetch("cart_id")])
      raise Closed if source[:status] == "canceled"

      payload.except("buyer", "context").merge(UCP::Wire.copy(source.slice(:line_items, :buyer, :context)))
    end

    private

    def change(operation, id, payload)
      action, kind = operation.split("_")
      id = "#{kind}_#{@sequence += 1}" if action == "create"
      key = [kind, id]
      current = @sessions.fetch(key) unless action == "create"
      return current if action == "get"

      return current if action == "complete" && current[:status] == "completed"
      raise Closed if %w[completed canceled].include?(current&.fetch(:status, nil))

      @sessions[key] = case action
                       when "create", "update" then session(kind, id, payload)
                       when "cancel" then current.merge(status: "canceled")
                       when "complete" then complete(current, payload)
                       else raise Failure
                       end
    end

    def convert(payload)
      cart = payload.fetch("cart_id")
      return @sessions.fetch(["checkout", @converted[cart]]) if @converted.key?(cart)

      input = hydrate(payload).except("cart_id")
      checkout = execute("create_checkout", nil, input)
      @converted[cart] = checkout.fetch(:id)
      checkout.merge!(cart_id: cart)
    end

    def session(kind, id, payload)
      lines = @catalog.quote(payload.fetch("line_items"))
      total = lines.sum { |line| line[:totals].first[:amount] }
      result = { id: id, currency: "USD", line_items: lines, totals: %w[subtotal total].map do |type|
        { type: type, amount: total }
      end }
      result[:context] = payload["context"] if payload["context"]
      result[:buyer] = payload["buyer"] if payload["buyer"]
      return result if kind == "cart"

      result.merge!(status: "ready_for_complete", links: [])
      result[:fulfillment] = shipment(lines, payload["fulfillment"]) if payload["fulfillment"]
      result
    end

    def shipment(lines, fulfillment)
      source = fulfillment.fetch("methods", []).first || {}
      addresses = source.fetch("destinations", []).map.with_index do |address, i|
        address.merge("id" => address.fetch("id", "address_#{i}"), "type" => "shipping_address")
      end
      ids = lines.map { |line| line[:id] }
      method = { id: "shipping", type: "shipping", line_item_ids: ids }
      if addresses.any?
        method[:destinations] = addresses
        method[:selected_destination_id] = addresses.first.fetch("id")
        option = { id: "ground", title: "Ground", totals: [{ type: "total", amount: 0 }] }
        method[:groups] = [{ id: "group", line_item_ids: ids, options: [option], selected_option_id: "ground" }]
      end
      { methods: [method] }
    end

    def mock_payment?(instruments)
      return false unless instruments.is_a?(Array) && instruments.size == 1

      instrument = instruments.first
      instrument["handler_id"] == "mock_payment_handler" &&
        instrument["credential"] == { "type" => "token", "token" => "success_token" }
    end

    def complete(current, payload)
      # No real instrument, authorization, charge or payment provider is accepted.
      instruments = payload.dig("payment", "instruments")
      raise Failure unless instruments == [] || mock_payment?(instruments)

      @catalog.reserve(current[:line_items])
      id = "order_#{current[:id]}"
      confirmation = { id: id, permalink_url: "https://merchant.example/orders/#{id}" }
      lines = current[:line_items].map do |line|
        line.merge(status: "processing", quantity: { total: line[:quantity], fulfilled: 0 })
      end
      @orders[id] = current.slice(:currency, :totals).merge(confirmation).merge(
        checkout_id: current[:id], fulfillment: {}, line_items: lines
      )
      current.merge(status: "completed", order: confirmation)
    end
  end
end
