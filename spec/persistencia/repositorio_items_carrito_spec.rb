require 'integration_helper'
require_relative '../../dominio/producto'
require_relative '../../dominio/item_carrito'
require_relative '../../persistencia/repositorio_items_carrito'
require_relative '../../persistencia/repositorio_productos'

describe RepositorioItemsCarrito, integration: true do
  let(:repositorio_productos_mock) do
    repositorio_productos_mock = double(RepositorioProductos) # rubocop:disable RSpec/VerifiedDoubles
    allow(repositorio_productos_mock).to receive(:find_by)

    repositorio_productos_mock
  end
  let(:repositorio) { described_class.new(repositorio_productos_mock) }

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
    let(:carrito_id) { 1 }

    before(:each) do
      allow(producto1).to receive(:id)
      allow(producto2).to receive(:id)
      allow(repositorio_productos_mock).to receive(:find_by).and_return(producto1, producto2)
    end

    it 'debería encontrar todos por id de carrito' do
      items_esperados = [ItemCarrito.new(producto1, 5), ItemCarrito.new(producto2, 2)]
      allow(repositorio_productos_mock).to receive(:find_by).and_return(producto1, producto2)
      items_esperados.each { |item| repositorio.guardar_con_carrito_id(item, carrito_id) }

      items_encontrados = repositorio.encontrar_todos_con_carrito_id(carrito_id)

      expect(items_encontrados).to eq items_esperados
    end

    it 'debería encontrar sólos los items con id de carrito' do
      item_esperado = ItemCarrito.new(producto1, 5)
      repositorio.guardar_con_carrito_id(item_esperado, carrito_id)
      repositorio.guardar_con_carrito_id(ItemCarrito.new(producto2, 2), carrito_id + 1)

      items_encontrados = repositorio.encontrar_todos_con_carrito_id(carrito_id)

      expect(items_encontrados).to eq [item_esperado]
    end
  end
end
