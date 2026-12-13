# frozen_string_literal: true

require "openssl"
require_relative "signatures/es256"

module UCP
  module Signatures
    def self.digest(bytes)
      "sha-256=:#{[OpenSSL::Digest::SHA256.digest(bytes)].pack('m0')}:"
    end
  end
end
