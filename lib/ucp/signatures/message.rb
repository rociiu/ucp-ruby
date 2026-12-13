# frozen_string_literal: true

require "uri"

module UCP
  module Signatures
    class Message
      BOUND = %w[idempotency-key ucp-agent webhook-id webhook-timestamp].freeze
      attr_reader :headers

      def initialize(headers:, body:, method: nil, url: nil, status: nil)
        @headers = headers.transform_keys(&:downcase)
        raise SignatureError if @headers.size != headers.size || @headers.key?("signature-agent")
        raise SignatureError unless @headers.values.all? { |v| v.is_a?(String) && !v.match?(/[\r\n]/) }

        @body = body.to_s
        @derived = status ? { "@status" => status.to_s } : target(method, url)
      end

      def target(method, url)
        uri = URI.parse(url)
        raise SignatureError unless uri.is_a?(URI::HTTPS) && uri.host && !uri.userinfo && !uri.fragment

        authority = uri.host.downcase
        authority += ":#{uri.port}" unless uri.port == 443
        fields = { "@method" => method.upcase, "@authority" => authority, "@path" => uri.path.empty? ? "/" : uri.path }
        fields["@query"] = "?#{uri.query}" if uri.query
        fields
      end

      def required
        names = @derived.keys
        names.push("content-digest", "content-type") unless @body.empty?
        names + (BOUND & headers.keys)
      end

      def base(names, params)
        raise SignatureError unless (required - names).empty? && names.uniq == names
        if names.include?("content-digest") && headers["content-digest"] != Signatures.digest(@body)
          raise SignatureError
        end

        lines = names.map do |name|
          value = @derived[name] || headers.fetch(name) { raise SignatureError }
          %("#{name}": #{value.strip})
        end
        (lines << %("@signature-params": #{params})).join("\n")
      end

      def inspect
        "#<UCP::Signatures::Message [REDACTED]>"
      end
    end

    class Signer
      def initialize(key:, kid:, clock: -> { Time.now.to_i }, lifetime: 300)
        raise ConfigurationError unless /\A[\w.:-]{1,128}\z/.match?(kid) && (1..300).cover?(lifetime)

        @key = key
        @kid = kid.dup.freeze
        @clock = clock
        @lifetime = lifetime
      end

      def sign(headers:, body:, **target)
        result = headers.dup
        result["Content-Digest"] = Signatures.digest(body) unless body.to_s.empty?
        message = Message.new(headers: result, body: body, **target)
        names = message.required
        now = @clock.call
        params = "(#{names.map(&:dump).join(' ')});created=#{now};expires=#{now + @lifetime};keyid=\"#{@kid}\""
        raw = ES256.sign(@key, message.base(names, params))
        result.merge("Signature-Input" => "sig1=#{params}", "Signature" => "sig1=:#{[raw].pack('m0')}:")
      end

      def inspect
        "#<UCP::Signatures::Signer [REDACTED]>"
      end
    end
  end
end
