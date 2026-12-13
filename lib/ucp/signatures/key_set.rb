# frozen_string_literal: true

module UCP
  module Signatures
    # One trusted identity and one explicitly configured key source per instance.
    class KeySet
      def initialize(profile_url:, jwks_url: nil, http: HTTP.new, clock: -> { Process.clock_gettime(:CLOCK_MONOTONIC) })
        @profile = profile_url.dup.freeze
        @source = (jwks_url || profile_url).dup.freeze
        [@profile, @source].each do |url|
          uri = URI.parse(url)
          raise ConfigurationError unless uri.is_a?(URI::HTTPS) && uri.host && !uri.userinfo && !uri.fragment
        end
        @http = http
        @clock = clock
        @mutex = Mutex.new
      end

      def call(profile)
        raise SignatureError unless profile == @profile

        @mutex.synchronize do
          now = @clock.call
          return @keys if @keys && now < @expires

          response = @http.call(method: "GET", url: @source)
          raise SignatureError unless response.status == 200

          document = JSON.parse(response.body, freeze: true, allow_comments: false, allow_duplicate_key: false)
          keys = document["keys"] if document.is_a?(Hash)
          raise SignatureError unless keys.is_a?(Array) && keys.all?(Hash)

          @expires = now + 60
          @keys = keys
        end
      rescue JSON::ParserError, TransportError
        raise SignatureError, "Unable to load verification keys"
      end

      def inspect
        "#<UCP::Signatures::KeySet [REDACTED]>"
      end
    end
  end
end
