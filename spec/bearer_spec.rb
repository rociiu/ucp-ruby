# frozen_string_literal: true

RSpec.describe UCP::Bearer do
  it "binds credentials to an explicit HTTPS origin before requesting a fresh token" do
    count = 0
    auth = described_class.new(origin: "https://api.example") { "token-#{count += 1}" }
    %w[https://api.example:8443 https://other.example http://api.example https://api.example@other %].each do |url|
      expect { auth.call(url) }.to raise_error(UCP::AuthenticationError)
    end
    expect(auth.call("https://API.example:443/path")).to eq("Authorization" => "Bearer token-1")
    expect(auth.inspect).not_to include("token")
    bad = described_class.new(origin: "https://api.example") { "bad\r\n" }
    expect { bad.call("https://api.example") }.to raise_error(UCP::AuthenticationError)
  end
end
