require 'integration_helper'
require_relative '../../dominio/carrito'
require_relative '../../dominio/item_carrito'
require_relative '../../persistencia/repositorio_carritos'
require_relative '../../persistencia/repositorio_items_carrito'

describe RepositorioCarritos, integration: true do
  let(:repositorio_items_mock) { instance_double(RepositorioItemsCarrito) }
  let(:repositorio) { described_class.new(repositorio_items_mock) }

  it 'deberia guardar y asignar id si el carrito es nuevo' do
    carrito = Carrito.new
    repositorio.save(carrito)
    expect(carrito.id).not_to be_nil
  end

  it 'debería guardar los items junto con el carrito' do
    carrito = Carrito.new
    carrito.agregar_item(instance_double(ItemCarrito))
    expect(repositorio_items_mock).to receive(:guardar_con_carrito_id)
    repositorio.save(carrito)
  end

  xit 'debería guardar y cargar un item junto con el carrito' do
    carrito = Carrito.new(1)
    carrito.agregar_item(instance_double(ItemCarrito))
    repositorio.save(carrito)
    carrito_encontrado = repositorio.find(carrito.id)

    expect(carrito_encontrado).to eq carrito
  end
end
