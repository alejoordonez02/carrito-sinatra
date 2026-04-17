require 'integration_helper'
require_relative '../../dominio/carrito'

describe 'RepositorioCarritos', integration: true do
  let(:repositorio) { described_class.new }

  xit 'deberia guardar y asignar id si el carrito es nuevo' do
    carrito_mock = instance_double(Carrito)
    expect(carrito_mock).to receive(:id=)
    repositorio.save(juan)
  end
end
