require 'spec_helper'
require_relative '../../dominio/item_carrito'
require_relative '../../dominio/checkout'

describe Checkout do
  describe '#initialize' do
    let(:item_mock) { instance_double(ItemCarrito) }
    let(:items) { [item_mock, item_mock] }
    let(:checkout) { described_class.new(items, nil) }

    before(:each) do
      allow(item_mock).to receive(:precio).and_return(100)
    end

    it 'debería responder a #items_carrito' do
      expect(checkout).to respond_to(:items_carrito)
      expect(checkout.items_carrito).to eq items
    end

    it 'debería calcular subtotal de una lista de items carrito' do
      expect(checkout.subtotal).to eq 200
    end

    it 'el total debería tener en cuenta el IVA' do
      iva = 1.21
      expect(checkout.total).to eq 200 * iva
    end
  end

  describe 'con descuento' do
    xit 'debería aplicar el descuento sobre el IVA' do
      promo = Promo.new('un-código', 20)
      item_mock = instance_double(ItemCarrito)
      allow(item_mock).to receive(:precio).and_return(100)

      checkout = described_class.new([item_mock], promo)
      expect(checkout.total).to eq 96.8
    end
  end
end
