# frozen_string_literal: true

require "webrick"
require "stringio"
require_relative "app"

port = Integer(ENV.fetch("PORT", "9292"))
endpoint = "http://127.0.0.1:#{port}"
discovery = UCP::Discovery.new(http: UCP::HTTP.new(local: true))
platform = lambda do |agent|
  case agent
  when 'profile="https://agent.example/profile"'
    Demo::App.profile(endpoint)
  when %r{\Aprofile="http://localhost:8285(/profiles/agent(?:-unsupported-version)?\.json)"\z}
    discovery.platform("http://127.0.0.1:8285#{Regexp.last_match(1)}")
  else raise Demo::Failure
  end
end
app = Demo::App.new(endpoint: endpoint, platform: platform)
server = WEBrick::HTTPServer.new(BindAddress: "127.0.0.1", Port: port, AccessLog: [])
servlet = Class.new(WEBrick::HTTPServlet::AbstractServlet) do
  define_method(:service) do |req, res|
    status, headers, body = app.call(req.meta_vars.merge("rack.input" => StringIO.new(req.body.to_s)))
    res.status = status
    headers.each { |key, value| res[key] = value }
    res.body = body.join
  end
end
server.mount("/", servlet)
%w[INT TERM].each { |signal| trap(signal) { server.shutdown } }
server.start
