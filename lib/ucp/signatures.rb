# frozen_string_literal: true

require "openssl"
require_relative "signatures/es256"
require_relative "signatures/message"
require_relative "signatures/key_set"
require_relative "signatures/verifier"

module UCP
  module Signatures
    def self.digest(bytes)
      "sha-256=:#{[OpenSSL::Digest::SHA256.digest(bytes)].pack('m0')}:"
    end
  end
end
