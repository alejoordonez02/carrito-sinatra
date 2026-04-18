require 'integration_helper'
require_relative '../../dominio/carrito'
require_relative '../../persistencia/repositorio_carritos'

describe RepositorioCarritos, integration: true do
  let(:repositorio) { described_class.new }

  it 'deberia guardar y asignar id si el carrito es nuevo' do
    carrito = Carrito.new
    repositorio.save(carrito)
    expect(carrito.id).not_to be_nil
  end

  xit 'debería guardar y cargar un item junto con el carrito' do
    carrito = Carrito.new(1)
    carrito.agregar_producto(instance_double(Producto), 5)
    repositorio.save(carrito)
    carrito_encontrado = repositorio.find(carrito.id)

    expect(carrito_encontrado).to eq carrito
  end
end
