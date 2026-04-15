require 'spec_helper'
require_relative '../../dominio/producto'

describe Producto do
  let(:sku) { '123-456-789' }
  let(:nombre) { 'producto-ejemplo' }
  let(:precio_unitario) { 123 }

  describe '#new' do
    # rubocop:disable RSpec/MultipleExpectations
    it 'debería crearse con SKU, nombre y precio unitario' do
      producto = described_class.new(sku, nombre, precio_unitario)

      expect(producto).to respond_to(:sku, :nombre, :precio_unitario)
      expect(producto.sku).to eq sku
      expect(producto.nombre).to eq nombre
      expect(producto.precio_unitario).to eq precio_unitario
    end
    # rubocop:enable RSpec/MultipleExpectations
  end

  it 'debería responder a fecha de creación y actualización' do
    producto = described_class.new(sku, nombre, precio_unitario)
    expect(producto).to respond_to(:updated_on, :created_on)
  end

  describe 'validaciones' do
    it 'debería tener SKU no nulo' do
      expect { described_class.new(nil, nombre, precio_unitario) }.to raise_error(ProductoInvalidoError, 'el sku es mandatorio')
    end

    it 'debería tener nombre no nulo' do
      expect { described_class.new(sku, nil, precio_unitario) }.to raise_error(ProductoInvalidoError, 'el nombre es mandatorio')
    end

    it 'debería tener precio unitario no nulo' do
      expect { described_class.new(sku, nombre, nil) }.to raise_error(ProductoInvalidoError, 'el precio unitario es mandatorio')
    end
  end

  describe '#==' do
    xit 'debería saber si es igual a otro' do
      producto1 = described_class.new(sku, nombre, precio_unitario)
      producto2 = described_class.new(sku, nombre, precio_unitario)

      expect(producto1).to eq producto2
    end
  end
end
