require 'spec_helper'
require_relative '../../dominio/carrito'

describe Carrito do
  let(:carrito) { described_class.new }

  describe '#initialize' do
    it 'debería inicializarse sin estar completado' do
      expect(carrito).to respond_to(:completado)
      expect(carrito.completado).to be false
    end

    it 'debería inicializarse vacío' do
      expect(carrito).to respond_to(:items)
      expect(carrito.items).to be_empty
    end
  end

  describe '#agregar_producto' do
    it 'debería poder agregar un producto' do
      producto_mock = instance_double(Producto)
      cantidad = 5
      carrito.agregar_producto(producto_mock, cantidad)
      item_carrito_esperado = ItemCarrito.new(producto_mock, cantidad)
      expect(carrito.items).to eq [item_carrito_esperado]
    end
  end

  it 'debería responder a fecha de creación y actualización' do
    carrito = described_class.new
    expect(carrito).to respond_to(:updated_on, :created_on)
  end
end
