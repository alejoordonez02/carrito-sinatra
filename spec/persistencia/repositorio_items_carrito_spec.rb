require 'integration_helper'
require_relative '../../dominio/item_carrito'
require_relative '../../persistencia/repositorio_items_carrito'
require_relative '../../persistencia/repositorio_productos'

describe RepositorioItemsCarrito, integration: true do
  let(:repositorio) { described_class.new(instance_double(RepositorioProductos)) }

  it 'debería guardar un item de carrito y asignarle un id' do
    producto_mock = instance_double(Producto)
    allow(producto_mock).to receive(:id).and_return(1)
    item_carrito = ItemCarrito.new(producto_mock, 5)

    repositorio.guardar_con_carrito_id(item_carrito, 1)

    expect(item_carrito.id).not_to be_nil
  end

  describe 'encontrar items' do
    let(:producto1) { instance_double(Producto) }
    let(:producto2) { instance_double(Producto) }

    before(:each) do
      allow(producto1, producto2).to receive(:id)
    end

    xit 'debería encontrar todos por id de carrito' do
      carrito_id = 1
      items_esperados = [ItemCarrito.new(producto1, 5, 1), ItemCarrito.new(producto2, 2, 2)]
      items_esperados.each { |item| repositorio.guardar_con_carrito_id(item, carrito_id) }

      items_encontrados = repositorio.encontrar_todos_con_carrito_id(carrito_id)

      expect(items_encontrados).to eq items_esperados
    end
  end
end
