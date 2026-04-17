require 'integration_helper'
# require_relative '../../dominio/item_carrito'
require_relative '../../dominio/producto'

describe 'ItemCarrito' do
  describe '#initialize' do
    xit 'debería inicializarse con un producto' do
      producto_mock = instance_double(Producto)
      item_carrito = ItemCarrito.new(producto_mock)

      expect(item_carrito.producto).to eq producto_mock
    end
  end
end
