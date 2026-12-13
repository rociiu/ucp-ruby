# frozen_string_literal: true

require "securerandom"

RSpec.describe UCP::Webhooks do
  it "accepts a signed order once and binds delivery metadata to the signature" do
    url = "https://platform.example/hooks"
    profile = "https://merchant.example/.well-known/ucp"
    key = OpenSSL::PKey::EC.generate("prime256v1")
    point = key.public_key.to_octet_string(:uncompressed)
    x, y = point.byteslice(1..).unpack("a32a32").map { |part| [part].pack("m0").tr("+/", "-_").delete_suffix("=") }
    jwk = { kty: "EC", crv: "P-256", kid: "merchant", x: x, y: y }
    verifier = UCP::Signatures::Verifier.new(profile_url: profile, keys: ->(_) { [jwk] })
    receiver = described_class.new(url: url, verifier: verifier)
    body = JSON.generate(ucp: { version: UCP::SPEC_VERSION }, id: "o1", checkout_id: "c1",
                         permalink_url: "https://merchant.example/o1", line_items: [], fulfillment: {},
                         currency: "USD", totals: [{ type: "total", amount: 0 }])
    headers = { "UCP-Agent" => %(profile="#{profile}"), "Content-Type" => "application/json",
                "Webhook-Id" => SecureRandom.uuid, "Webhook-Timestamp" => Time.now.to_i.to_s }
    signed = UCP::Signatures::Signer.new(key: key, kid: "merchant")
                                    .sign(method: "POST", url: url, headers: headers, body: body)
    expect { receiver.receive(headers: headers, body: body) }.to raise_error(UCP::SignatureError)
    expect { receiver.receive(headers: signed.merge("Webhook-Id" => SecureRandom.uuid), body: body) }
      .to raise_error(UCP::SignatureError)
    expect(receiver.receive(headers: signed, body: body).id).to eq("o1")
    expect { receiver.receive(headers: signed, body: body) }.to raise_error(UCP::SignatureError)
  end
end
