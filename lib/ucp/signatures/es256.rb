# frozen_string_literal: true

module UCP
  module Signatures
    module ES256
      module_function

      def sign(key, base)
        raise SignatureError unless key.is_a?(OpenSSL::PKey::EC) && key.group.curve_name == "prime256v1" && key.private?

        sequence = OpenSSL::ASN1.decode(key.sign("SHA256", base))
        sequence.value.map { |integer| integer.value.to_s(2).rjust(32, "\x00") }.join
      end

      def verify!(jwk, base, signature)
        raise SignatureError unless signature.bytesize == 64

        values = signature.unpack("a32a32").map { |part| OpenSSL::ASN1::Integer.new(OpenSSL::BN.new(part, 2)) }
        der = OpenSSL::ASN1::Sequence.new(values).to_der
        raise SignatureError unless public_key(jwk).verify("SHA256", der, base)

        true
      rescue OpenSSL::OpenSSLError, ArgumentError, KeyError
        raise SignatureError
      end

      def check_usage!(jwk)
        raise SignatureError unless jwk["kty"] == "EC" && jwk["crv"] == "P-256" && !jwk.key?("d")
        raise SignatureError unless jwk.fetch("use", "sig") == "sig" && jwk.fetch("alg", "ES256") == "ES256"

        operations = jwk.fetch("key_ops", ["verify"])
        raise SignatureError unless operations.is_a?(Array) && operations.include?("verify")
      end

      def public_key(jwk)
        check_usage!(jwk)
        point = "\x04".b + coordinate(jwk.fetch("x")) + coordinate(jwk.fetch("y"))
        asn = OpenSSL::ASN1
        algorithm = asn::Sequence.new(%w[id-ecPublicKey prime256v1].map { |id| asn::ObjectId.new(id) })
        key = OpenSSL::PKey.read(asn::Sequence.new([algorithm, asn::BitString.new(point)]).to_der)
        key.check_key
        key
      end

      def coordinate(value)
        raise SignatureError unless value.is_a?(String) && /\A[A-Za-z0-9_-]{43}\z/.match?(value)

        "#{value.tr('-_', '+/')}=".unpack1("m0")
      end
    end
  end
end
