# frozen_string_literal: true

module Demo
  class Failure < StandardError; end

  class Catalog
    def initialize
      @stock = 12
    end

    def product
      price = { amount: 1500, currency: "USD" }
      variant = { id: "sku_1", title: "Blue mug", description: { plain: "Stoneware" }, price: price,
                  inputs: [{ id: "sku_1", match: "exact" }] }
      { id: "mug", title: "Mug", description: { plain: "Stoneware" }, price_range: { min: price, max: price },
        variants: [variant] }
    end

    def lookup(operation, payload)
      case operation
      when "get_product"
        raise Failure unless %w[mug sku_1].include?(payload["id"])

        { product: product }
      when "lookup_catalog"
        { products: payload.fetch("ids").intersect?(%w[mug sku_1]) ? [product] : [] }
      when "search_catalog"
        { products: "blue mug".include?(payload["query"].to_s.downcase) ? [product] : [] }
      end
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
      @sequence = 0
    end

    def execute(operation, id, payload)
      return @catalog.lookup(operation, payload) if operation.include?("catalog") || operation == "get_product"
      return @orders.fetch(id) if operation == "get_order"

      action, kind = operation.split("_")
      id = "#{kind}_#{@sequence += 1}" if action == "create"
      key = [kind, id]
      current = @sessions.fetch(key) unless action == "create"
      return current if action == "get"

      raise Failure if %w[completed canceled].include?(current&.fetch(:status, nil))

      @sessions[key] = case action
                       when "create", "update" then session(kind, id, payload)
                       when "cancel" then current.merge(status: "canceled")
                       when "complete" then complete(current, payload)
                       else raise Failure
                       end
    end

    private

    def session(kind, id, payload)
      lines = @catalog.quote(payload.fetch("line_items"))
      total = lines.sum { |line| line[:totals].first[:amount] }
      result = { id: id, currency: "USD", line_items: lines, totals: [{ type: "total", amount: total }] }
      kind == "cart" ? result : result.merge(status: "ready_for_complete", links: [])
    end

    def complete(current, payload)
      # No real instrument, authorization, charge or payment provider is accepted.
      raise Failure unless payload["payment"] == { "instruments" => [] }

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
