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

  describe '#agregar_producto' do
    xit 'debería poder agregar un producto' do
      carrito = described_class.new
      expect(carrito).to respond_to(:agregar_producto)
      # TODO: cambiar por instance_double cuando exista ItemProducto
      item_producto_mock = double(ItemProducto) # rubocop:disable RSpec/VerifiedDoubles
      carrito.agregar_producto(item_producto_mock)
      expect(carrito.productos).to_eq [item_producto_mock]
    end
  end

  it 'debería responder a fecha de creación y actualización' do
    carrito = described_class.new
    expect(carrito).to respond_to(:updated_on, :created_on)
  end
end
