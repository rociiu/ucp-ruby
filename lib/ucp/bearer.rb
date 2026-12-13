# frozen_string_literal: true

require "uri"

module UCP
  class Bearer
    def initialize(origin:, &provider)
      @origin = authority(origin)
      @provider = provider || raise(ConfigurationError)
    end

    def call(url)
      raise AuthenticationError unless authority(url) == @origin

      token = @provider.call
      raise AuthenticationError unless token.is_a?(String) && %r{\A[A-Za-z0-9._~+/-]+=*\z}.match?(token)

      { "Authorization" => "Bearer #{token}" }
    end

    def inspect
      "#<UCP::Bearer [REDACTED]>"
    end

    private

    def authority(url)
      uri = URI.parse(url)
      raise AuthenticationError unless uri.is_a?(URI::HTTPS) && uri.host && !uri.userinfo && !uri.fragment

      [uri.host.downcase, uri.port]
    rescue URI::Error
      raise AuthenticationError
    end
  end
end
