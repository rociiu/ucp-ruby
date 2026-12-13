# frozen_string_literal: true

require "benchmark"
puts RUBY_DESCRIPTION
puts "require ms #{Benchmark.realtime { require 'ucp' } * 1000}"
klass = UCP::Models::CheckoutCreateRequest
data = { line_items: [{ item: { id: "sku_1" }, quantity: 1 }] }
model = klass.new(**data)
json = model.to_json
large = JSON.generate(line_items: data[:line_items] * 1000)
UCP::Validation.validate!(model, schema: "CheckoutCreateRequest")
Benchmark.bm(18) do |bench|
  bench.report("new x10000") { 10_000.times { klass.new(**data) } }
  bench.report("from_json x10000") { 10_000.times { klass.from_json(json) } }
  bench.report("to_json x10000") { 10_000.times { model.to_json } }
  bench.report("validate x1000") { 1000.times { UCP::Validation.validate(model, schema: "CheckoutCreateRequest") } }
  bench.report("1000 items x100") { 100.times { klass.from_json(large).to_json } }
end
puts "Final RSS KiB #{`ps -o rss= -p #{Process.pid}`.strip}"
