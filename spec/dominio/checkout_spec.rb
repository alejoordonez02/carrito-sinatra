require 'spec_helper'
require_relative '../../dominio/item_carrito'
require_relative '../../dominio/checkout'

describe Checkout do
  it 'debería calcular subtotal de una lista de items carrito' do
    item_mock = instance_double(ItemCarrito)
    allow(item_mock).to receive(:precio).and_return(100)
    items = [item_mock, item_mock]

    checkout = described_class.new(items, nil)

    expect(checkout.subtotal).to eq 200
  end
end
