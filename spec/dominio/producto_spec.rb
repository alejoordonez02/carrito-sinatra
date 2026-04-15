require 'spec_helper'
require_relative '../../dominio/producto'

describe Producto do
  describe '#new' do
    # rubocop:disable RSpec/MultipleExpectations
    it 'debería crearse con SKU, nombre y precio unitario' do
      producto = described_class.new('123-456-789', 'producto-ejemplo', 123)

      expect(producto).to respond_to(:sku, :nombre, :precio_unitario)
      expect(producto.sku).to eq '123-456-789'
      expect(producto.nombre).to eq 'producto-ejemplo'
      expect(producto.precio_unitario).to eq 123
    end
    # rubocop:enable RSpec/MultipleExpectations
  end

  it 'debería responder a fecha de creación y actualización' do
    producto = described_class.new('123-456-789', 'producto-ejemplo', 123)
    expect(producto).to respond_to(:updated_on, :created_on)
  end

  describe 'validaciones' do
    it 'debería tener SKU no nulo' do
      expect { described_class.new(nil, 'producto-ejemplo', 123) }.to raise_error(ProductoInvalidoError, 'el sku es mandatorio')
    end

    xit 'debería tener nombre no nulo' do
      expect { described_class.new('123-456-789', nil, 123) }.to raise_error(ProductoInvalidoError, 'el nombre es mandatorio')
    end
  end
end
