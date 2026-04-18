require 'integration_helper'
require_relative '../../dominio/item_carrito'
# require_relative '../../persistencia/repositorio_items_carrito'
require_relative '../../persistencia/repositorio_productos'

describe 'RepositorioItemsCarrito', integration: true do
  let(:repositorio) { described_class.new(instance_double(RepositorioProductos)) }

  xit 'debería guardar un item de carrito y asignarle un id' do
    producto_mock = instance_double(Producto)
    allow(producto_mock).to receive(:id).and_return(1)
    item_carrito = ItemCarrito.new(producto_mock, 5)

    repositorio.guardar_con_carrito_id(item_carrito, 1)

    expect(item_carrito.id).not_to be_nil
  end
end
