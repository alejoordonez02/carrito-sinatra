require 'integration_helper'
require_relative '../../dominio/carrito'
require_relative '../../persistencia/repositorio_carritos'

describe RepositorioCarritos, integration: true do
  let(:repositorio) { described_class.new }
  let(:carrito) { Carrito.new }

  it 'deberia guardar y asignar id si el carrito es nuevo' do
    repositorio.save(carrito)
    expect(carrito.id).not_to be_nil
  end
end
