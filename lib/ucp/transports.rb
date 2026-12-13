# frozen_string_literal: true

require "securerandom"
require "uri"

module UCP
  module Transports
    class REST
      def initialize(profile_url:, http: HTTP.new, retries: 0, auth: nil, signatures: {})
        uri = URI.parse(profile_url)
        raise ConfigurationError unless uri.is_a?(URI::HTTPS) && uri.host && !uri.userinfo && !uri.fragment
        raise ConfigurationError unless retries.is_a?(Integer) && retries.between?(0, 3)

        @agent = %(profile="#{profile_url}")
        @http = http
        @retries = retries
        @auth = auth
        @signer = signatures[:signer]
        @verifier = signatures[:verifier]
      end

      def call(operation, endpoint:, id: nil, payload: nil, idempotency_key: nil)
        url = operation.url(endpoint, id)
        body = serialize(operation.request_schema, payload)
        headers = request_headers(operation, idempotency_key, body)
        headers.merge!(@auth.call(url)) if @auth
        args = { method: operation.method, url: url, headers: headers, body: body }
        args[:headers] = @signer.sign(**args) if @signer
        response = transmit(args)
        raise SignatureError if @verifier && !@verifier.verify_response!(response)

        decode(operation, response, headers["Request-Id"])
      end

      def inspect
        "#<UCP::Transports::REST>"
      end

      private

      def request_headers(operation, key, body)
        headers = { "UCP-Agent" => @agent, "Request-Id" => SecureRandom.uuid, "Accept" => "application/json" }
        headers["Content-Type"] = "application/json" if body || operation.method == "POST"
        raise ConfigurationError if key && (!operation.idempotent_key? || !/\A[!-~]{1,255}\z/.match?(key))

        headers["Idempotency-Key"] = key || SecureRandom.uuid if operation.idempotent_key?
        headers
      end

      def transmit(args)
        remaining = @retries
        begin
          @http.call(**args)
        rescue TransportError
          raise unless args[:method] == "GET" && remaining.positive?

          remaining -= 1
          retry
        end
      end

      def serialize(schema, payload)
        raise ConfigurationError if !schema && !payload.nil?
        return unless schema

        data = Wire.copy(payload)
        Validation.validate!(data, schema: schema)
        JSON.generate(data)
      end

      def decode(operation, response, request_id)
        status = response.status
        schema = operation.response_schema(status)
        raise AuthenticationError if [401, 403].include?(status)
        raise ProtocolError.new(status, "unexpected_status", request_id) unless schema || status >= 400

        data = parse(response, request_id)
        raise_failure(data, status, request_id) if !schema || data.dig("ucp", "status") == "error"
        Validation.validate!(data, schema: schema)
        Specification.check!(data.dig("ucp", "version"))
        Models.const_get(schema, false).from_h(data)
      rescue TypeError, JSON::ParserError
        raise ProtocolError.new(status, "invalid_response", request_id)
      end

      def parse(response, request_id)
        status = response.status
        media_type = response.headers["content-type"].to_s.partition(";").first.strip.downcase
        raise ProtocolError.new(status, "invalid_content_type", request_id) unless media_type == "application/json"

        data = JSON.parse(response.body, allow_comments: false, allow_duplicate_key: false)
        raise ProtocolError.new(status, "invalid_response", request_id) unless data.is_a?(Hash)

        data
      end

      def raise_failure(data, status, request_id)
        code = data.dig("messages", 0, "code") || data["code"]
        code = "error" unless code.is_a?(String) && /\A[\w.-]{1,128}\z/.match?(code)
        raise ProtocolError.new(status, code, request_id)
      end
    end
  end
end
