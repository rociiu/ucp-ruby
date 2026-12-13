# frozen_string_literal: true

RSpec.describe UCP::Signatures do
  let(:fixture) { JSON.parse(File.read("spec/fixtures/contracts/python_signature.json.in")) }
  let(:request) { fixture.except("jwk").transform_keys(&:to_sym) }
  let(:profile) { "https://agent.example/profile" }
  let(:keys) { [fixture.fetch("jwk")] }
  let(:now) { 1_700_000_000 }
  let(:verifier) do
    described_class::Verifier.new(profile_url: profile, clock: -> { now }, keys: lambda { |url|
      expect(url).to eq(profile)
      keys
    })
  end

  it "authenticates the official Python sample and respects key removal" do
    expect(verifier.verify!(**request)).to be(true)
    keys.clear
    expect { verifier.verify!(**request) }.to raise_error(UCP::SignatureError)
    expect(verifier.inspect).to include("REDACTED")
  end

  it "rejects ambiguous fields, missing coverage, target and payload tampering" do
    [{ "UCP-Agent" => "other" }, { "Signature" => "bad" }, { "Signature-Input" => "invalid" },
     { "Webhook-Id" => "unsigned" }, { "Content-Type" => "text/plain" }, { "ucp-agent" => "duplicate" }].each do |patch|
      expect { verifier.verify!(**request, headers: request[:headers].merge(patch)) }.to raise_error(UCP::SignatureError)
    end
    expect { verifier.verify!(**request, body: "altered") }.to raise_error(UCP::SignatureError)
    expect { verifier.verify!(**request, url: "https://other.example/ask?q=1") }.to raise_error(UCP::SignatureError)
    expect(described_class::Message.new(**request).inspect).to include("REDACTED")
  end

  it "issues fresh signatures and checks response status and expiration" do
    key = OpenSSL::PKey::EC.generate("prime256v1")
    coords = key.public_key.to_octet_string(:uncompressed).byteslice(1..).unpack("a32a32")
    x, y = coords.map { |part| [part].pack("m0").tr("+/", "-_").delete_suffix("=") }
    keys << keys.first.merge("kid" => "new", "x" => x, "y" => y)
    signer = described_class::Signer.new(key: key, kid: "new", clock: -> { now })
    headers = { "Content-Type" => "application/json" }
    signed = signer.sign(headers: headers, body: "{}", status: 200)
    expect(verifier.verify_response!(UCP::HTTP::Response.new(200, signed, "{}"))).to be(true)
    expect { verifier.verify_response!(UCP::HTTP::Response.new(201, signed, "{}")) }.to raise_error(UCP::SignatureError)
    signed = signer.sign(**request, headers: headers.merge("UCP-Agent" => %(profile="#{profile}")))
    expect(verifier.verify!(**request, headers: signed)).to be(true)
    expect(signer.inspect).to include("REDACTED")
  end

  context "when expired" do
    let(:now) { 1_700_000_301 }

    it "fails closed" do
      expect { verifier.verify!(**request) }.to raise_error(UCP::SignatureError)
    end
  end
end
