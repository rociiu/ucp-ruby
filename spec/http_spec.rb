# frozen_string_literal: true

RSpec.describe UCP::HTTP do
  def exchange(response, **options)
    server = TCPServer.new("127.0.0.1", 0)
    thread = Thread.new do
      client = server.accept
      client.gets("\r\n\r\n")
      client.write("HTTP/1.1 #{response}")
      client.close
    end
    described_class.new(local: true, **options).call(method: "GET", url: "http://127.0.0.1:#{server.addr[1]}/")
  ensure
    server.close
    thread.join
  end

  it "restricts loopback to opt-in and never follows redirects" do
    %w[http://127.0.0.1 https://127.0.0.1 https://user@host file:///a https://[::1] https://[]].each do |url|
      expect { described_class.new.call(method: "GET", url: url) }.to raise_error(UCP::TransportError)
    end
    expect { exchange("302 Found\r\nLocation: http://localhost/\r\n\r\n") }.to raise_error(UCP::TransportError)
    result = exchange("200 OK\r\nContent-Length: 2\r\n\r\n{}")
    expect(result.body).to eq("{}")
    expect(result.inspect).not_to include("{}")
  end

  it "bounds both declared and streamed sizes" do
    ["Content-Length: 10\r\n\r\n0123456789", "Connection: close\r\n\r\n0123456789"].each do |data|
      expect { exchange("200 OK\r\n#{data}", max_bytes: 3) }.to raise_error(UCP::TransportError)
    end
  end

  it "checks all addresses and pins the validated destination while retaining the TLS hostname" do
    answers = [%w[8.8.8.8], %w[8.8.8.8 169.254.169.254]]
    http = described_class.new(resolver: ->(_) { answers.shift })
    allow_any_instance_of(Net::HTTP).to receive(:start) do |connection|
      expect(connection.ipaddr).to eq("8.8.8.8")
      expect(connection.address).to eq("merchant.example")
      expect(connection.verify_hostname).to be(true)
      expect(connection.max_retries).to be_zero
    end
    http.call(method: "GET", url: "https://merchant.example")
    expect { http.call(method: "GET", url: "https://merchant.example") }.to raise_error(UCP::TransportError)
  end
end
