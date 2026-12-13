# frozen_string_literal: true

RSpec.describe UCP::Signatures::ES256 do
  it "verifies RFC 7515 Appendix A.3 using public coordinates and raw r||s" do
    key = { "kty" => "EC", "crv" => "P-256", "x" => "f83OJ3D2xF1Bg8vub9tLe1gHMzV76e8Tus9uPHvRVEU",
            "y" => "x_FEzRu9m36HLN_tue659LNpXW6pCyStikYjKIWI5a0" }
    input = "eyJhbGciOiJFUzI1NiJ9.eyJpc3MiOiJqb2UiLA0KICJleHAiOjEzMDA4MTkzODAsDQogImh0dHA6Ly9leGFt" \
            "cGxlLmNvbS9pc19yb290Ijp0cnVlfQ"
    raw = "DtEhU3ljbEg8L38VWAfUAqOyKAM6-Xx-F4GawxaepmXFCgfTjDxw5djxLa8ISlSApmWQxfKTUJqPP3-Kg6NU1Q=="
          .tr("-_", "+/").unpack1("m0")
    expect(described_class.verify!(key, input, raw)).to be(true)
    [{ "alg" => "none" }, { "use" => "enc" }, { "x" => "bad" }, { "y" => "a" * 43 }].each do |changes|
      expect { described_class.verify!(key.merge(changes), input, raw) }.to raise_error(UCP::SignatureError)
    end
    expect { described_class.verify!(key, input.reverse, raw) }.to raise_error(UCP::SignatureError)
  end

  it "produces a fixed width ES256 signature and a SHA-256 content digest" do
    key = OpenSSL::PKey::EC.generate("prime256v1")
    expect(described_class.sign(key, "hello").bytesize).to eq(64)
    expect(UCP::Signatures.digest("hello")).to eq("sha-256=:LPJNul+wow4m6DsqxbninhsWHlwfp0JecwQzYpOLmCQ=:")
  end
end
