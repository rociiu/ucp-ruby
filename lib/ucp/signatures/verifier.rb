# frozen_string_literal: true

module UCP
  module Signatures
    class Input
      attr_reader :names, :params, :signature, :kid

      def initialize(headers, now)
        input = headers.fetch("signature-input")
        raise SignatureError if input.bytesize > 4096

        label, @params = input.split("=", 2)
        raise SignatureError unless /\A[a-z][a-z0-9_.*-]*\z/.match?(label) && params

        list, *arguments = params.split(";", -1)
        raise SignatureError unless /\A\("@?[a-z0-9-]+"(?: "@?[a-z0-9-]+")*\)\z/.match?(list)

        @names = list.scan(/"([^"]+)"/).flatten
        parse_arguments(arguments, now)
        match = %r{\A#{Regexp.escape(label)}=:([a-zA-Z0-9+/]{86}==):\z}.match(headers.fetch("signature"))
        raise SignatureError unless match

        @signature = match[1].unpack1("m0")
      rescue KeyError, ArgumentError
        raise SignatureError
      end

      def parse_arguments(arguments, now)
        args = arguments.to_h { |arg| arg.split("=", 2) }
        raise SignatureError unless args.size == arguments.size && (args.keys - %w[keyid created expires alg]).empty?
        raise SignatureError if args["alg"] && args["alg"] != '"ecdsa-p256-sha256"'

        @kid = args.fetch("keyid")[/\A"([\w.:-]{1,128})"\z/, 1]
        raise SignatureError unless kid

        created = timestamp(args.fetch("created"))
        expires = args["expires"] ? timestamp(args["expires"]) : created + 300
        raise SignatureError unless created <= now && now < expires && expires <= created + 300
      end

      def timestamp(value)
        raise SignatureError unless /\A[0-9]{1,15}\z/.match?(value)

        value.to_i
      end
    end

    class Verifier
      def initialize(profile_url:, keys:, clock: -> { Time.now.to_i })
        uri = URI.parse(profile_url)
        raise ConfigurationError unless uri.is_a?(URI::HTTPS) && uri.host && !uri.userinfo && !uri.fragment

        @profile = profile_url.dup.freeze
        @keys = keys
        @clock = clock
      end

      def verify!(**request)
        message = Message.new(**request)
        raise SignatureError unless message.headers["ucp-agent"] == %(profile="#{@profile}")

        authenticate(message)
      end

      def verify_response!(response)
        authenticate(Message.new(status: response.status, headers: response.headers, body: response.body))
      end

      def inspect
        "#<UCP::Signatures::Verifier [REDACTED]>"
      end

      private

      def authenticate(message)
        input = Input.new(message.headers, @clock.call)
        base = message.base(input.names, input.params)
        keys = Wire.copy(@keys.call(@profile))
        raise SignatureError unless keys.is_a?(Array) && keys.all?(Hash)

        matches = keys.select { |key| key["kid"] == input.kid }
        raise SignatureError unless matches.length == 1

        ES256.verify!(matches.first, base, input.signature)
      end
    end
  end
end
