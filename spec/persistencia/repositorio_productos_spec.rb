require 'integration_helper'

xdescribe 'RepositorioProductos', integration: true do
  let(:repositorio) { described_class.new }
  # TODO: cambiar por instance_double cuando Producto exista
  let(:producto) { double('Producto') } # rubocop:disable RSpec/VerifiedDoubles

  xit 'deberia guardar y asignar id si el producto es nuevo' do
    allow(producto).to receive(id).and_return(nil)
    expect(producto).to receive(:id=) do |new_id|
      expect(new_id).not_to be_nil
    end
    repositorio.save(producto)
  end
end
