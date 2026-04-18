require 'spec_helper'
require_relative '../../dominio/item_carrito'

describe 'Checkout' do
  xit 'debería calcular el total de un carrito de usuario' do
    item_mock = instance_double(ItemCarrito)
    allow(item_mock).to receive(:precio).and_return(100)
    items = [item_mock, item_mock]

    checkout = Checkout.new(items, nil)

    expect(checkout.total).to eq 200
  end
end
