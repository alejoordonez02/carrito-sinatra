require 'spec_helper'
require_relative '../../dominio/carrito'

describe Carrito do
  describe '#initialize' do
    it 'debería inicializarse sin estar completado' do
      carrito = described_class.new
      expect(carrito).to respond_to(:completado)
      expect(carrito.completado).to be false
    end

    it 'debería inicializarse vacío' do
      carrito = described_class.new
      expect(carrito).to respond_to(:productos)
      expect(carrito.productos).to be_empty
    end
  end

  xit 'debería responder a fecha de creación y actualización' do
    producto = described_class.new(sku, nombre, precio_unitario)
    expect(producto).to respond_to(:updated_on, :created_on)
  end
end
