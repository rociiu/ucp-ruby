# frozen_string_literal: true

require "net/http"
require "ipaddr"
require "openssl"

module UCP
  class HTTP
    Response = Data.define(:status, :headers, :body) do
      def inspect
        "#<UCP::HTTP::Response status=#{status}>"
      end
    end

    BLOCKED = %w[0.0.0.0/8 10.0.0.0/8 100.64.0.0/10 127.0.0.0/8 169.254.0.0/16 172.16.0.0/12 192.0.0.0/24 192.0.2.0/24
                 192.88.99.0/24 192.168.0.0/16 198.18.0.0/15 198.51.100.0/24 203.0.113.0/24 224.0.0.0/4 240.0.0.0/4
                 2001::/23 2001:db8::/32 2002::/16 3fff::/20].map { |n| IPAddr.new(n) }.freeze

    def initialize(timeout: 5, max_bytes: 1_048_576, local: false, resolver: nil)
      raise ConfigurationError unless timeout.positive? && max_bytes.positive?

      @timeout = timeout
      @limit = max_bytes
      @local = local
      @resolver = resolver || lambda { |host|
        Addrinfo.getaddrinfo(host, nil, nil, :STREAM, timeout: timeout).map(&:ip_address)
      }
    end

    def call(method:, url:, headers: {}, body: nil)
      uri = URI.parse(url)
      address = destination(uri)
      request = Net::HTTPGenericRequest.new(method, !body.nil?, true, uri.request_uri,
                                            { "Accept-Encoding" => "identity" }.merge(headers))
      request.body = body
      connection(uri, address).start { |http| receive(http, request) }
    rescue URI::Error, IPAddr::Error, SocketError, SystemCallError, IOError, Timeout::Error,
           OpenSSL::SSL::SSLError, Net::HTTPBadResponse, Net::ProtocolError
      raise TransportError, "HTTP connection failed"
    end

    private

    def destination(uri)
      raise TransportError unless uri.is_a?(URI::HTTP) && uri.hostname && !uri.userinfo && !uri.fragment
      return uri.hostname if @local && %w[127.0.0.1 ::1].include?(uri.hostname)

      raise TransportError unless uri.scheme == "https"

      addresses = @resolver.call(uri.hostname)
      raise TransportError if addresses.empty? || addresses.any? { |address| blocked?(IPAddr.new(address)) }

      addresses.first
    end

    def blocked?(ip)
      (ip.ipv6? && !IPAddr.new("2000::/3").include?(ip)) || BLOCKED.any? { |range| range.include?(ip) }
    end

    def connection(uri, address)
      http = Net::HTTP.new(uri.hostname, uri.port, nil)
      http.ipaddr = address
      http.use_ssl = uri.scheme == "https"
      http.verify_mode = OpenSSL::SSL::VERIFY_PEER
      http.verify_hostname = true
      http.open_timeout = http.read_timeout = http.write_timeout = @timeout
      http.max_retries = 0
      http
    end

    def receive(http, request)
      http.request(request) do |response|
        raise TransportError if response.is_a?(Net::HTTPRedirection) && response.code != "304"
        raise TransportError if response["content-length"].to_i > @limit

        bytes = +"".b
        response.read_body do |chunk|
          raise TransportError if bytes.bytesize + chunk.bytesize > @limit

          bytes << chunk
        end
        return Response.new(response.code.to_i, response.each_header.to_h, bytes)
      end
    end
  end
end
