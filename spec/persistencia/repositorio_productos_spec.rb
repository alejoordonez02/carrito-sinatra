require 'integration_helper'
require_relative '../../persistencia/repositorio_productos'
require_relative '../../dominio/producto'

describe RepositorioProductos, integration: true do
  let(:repositorio) { described_class.new }
  let(:producto) { Producto.new('123-456-789', 'producto-de-ejemplo', 5678) }

  it 'deberia guardar y asignar id si el producto es nuevo' do
    allow(producto).to receive(:id).and_return(nil)
    expect(producto).to receive(:id=) do |new_id|
      expect(new_id).not_to be_nil
    end
    repositorio.save(producto)
  end

  it 'debería recuperar producto por sku' do
    repositorio.save(producto)
    expect(repositorio.find_by_sku(producto.sku)).to eq(producto)
  end
end
