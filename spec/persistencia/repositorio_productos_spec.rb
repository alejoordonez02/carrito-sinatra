require 'integration_helper'
require_relative '../../persistencia/repositorio_productos'
require_relative '../../dominio/producto'

describe RepositorioProductos, integration: true do
  let(:repositorio) { described_class.new }
  let(:producto) do
    producto = instance_double(Producto)
    allow(producto).to receive(:sku)
    allow(producto).to receive(:nombre)
    allow(producto).to receive(:precio_unitario)
    allow(producto).to receive(:id)
    allow(producto).to receive(:updated_on)
    allow(producto).to receive(:created_on)

    producto
  end

  it 'deberia guardar y asignar id si el producto es nuevo' do
    allow(producto).to receive(:id).and_return(nil)
    expect(producto).to receive(:id=) do |new_id|
      expect(new_id).not_to be_nil
    end
    repositorio.save(producto)
  end

  xit 'debería recuperar producto por sku' do
    repositorio.save(producto)
    expect(repositorio.find_by_sku(producto.mail)).to eq(producto)
  end
end
