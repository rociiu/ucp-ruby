# frozen_string_literal: true

module UCP
  class Webhooks
    class ReplayStore
      def initialize(limit: 10_000)
        @limit = limit
        @entries = {}
        @mutex = Mutex.new
      end

      def claim!(id, now)
        @mutex.synchronize do
          @entries.delete_if { |_, expires| expires <= now }
          raise SignatureError if @entries.key?(id) || @entries.size >= @limit

          @entries[id] = now + 86_400
        end
      end
    end

    def initialize(url:, verifier:, store: ReplayStore.new, clock: -> { Time.now.to_i })
      @url = url.dup.freeze
      @verifier = verifier
      @store = store
      @clock = clock
    end

    def receive(headers:, body:)
      raise SignatureError unless @verifier.verify!(method: "POST", url: @url, headers: headers, body: body)

      fields = headers.transform_keys(&:downcase)
      id = fields["webhook-id"]
      now = @clock.call
      raise SignatureError unless /\A[\da-f]{8}-(?:[\da-f]{4}-){3}[\da-f]{12}\z/i.match?(id)
      raise SignatureError unless /\A\d{1,15}\z/.match?(fields["webhook-timestamp"])

      order = Models::Order.from_json(body)
      Validation.validate!(order, schema: "Order")
      Specification.check!(order.ucp.version)
      @store.claim!(id.downcase, now)
      order
    end
  end
end
