require 'integration_helper'
require_relative '../../dominio/item_carrito'
require_relative '../../dominio/producto'

describe ItemCarrito do
  describe '#initialize' do
    it 'debería inicializarse con un producto' do
      producto_mock = instance_double(Producto)
      item_carrito = described_class.new(producto_mock, 1)

      expect(item_carrito.producto).to eq producto_mock
    end

    it 'debería inicializarse con una cantidad' do
      cantidad = 5
      item_carrito = described_class.new(instance_double(Producto), cantidad)

      expect(item_carrito.cantidad).to eq cantidad
    end
  end

  describe '#==' do
    it 'debería saber si es igual a otro' do
      producto_mock = instance_double(Producto)
      item_carrito1 = described_class.new(producto_mock, 5)
      item_carrito2 = described_class.new(producto_mock, 5)
      expect(item_carrito1).to eq item_carrito2
    end
  end
end
