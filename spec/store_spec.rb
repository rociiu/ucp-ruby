# frozen_string_literal: true

require_relative "../examples/merchant/store"

RSpec.describe Demo::Store do
  it "prices from inventory and refuses real instruments, overselling and repeat completion" do
    store = described_class.new
    payload = { "line_items" => [{ "item" => { "id" => "sku_1", "price" => 1 }, "quantity" => 7 }] }
    first, second = Array.new(2) { store.execute("create_checkout", nil, payload) }
    expect(first[:totals].first[:amount]).to eq(10_500)
    expect { store.execute("complete_checkout", first[:id], { "payment" => { "instruments" => [{}] } }) }
      .to raise_error(Demo::Failure)
    payment = { "payment" => { "instruments" => [] } }
    completed = store.execute("complete_checkout", first[:id], payment)
    order = store.execute("get_order", completed.dig(:order, :id), {})
    expect(order[:line_items].first[:quantity]).to eq(total: 7, fulfilled: 0)
    [first, second].each do |session|
      expect { store.execute("complete_checkout", session[:id], payment) }.to raise_error(Demo::Failure)
    end
  end
end
