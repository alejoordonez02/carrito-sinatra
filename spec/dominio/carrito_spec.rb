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

  describe '#agregar_item' do
    it 'debería poder agregar un item' do
      producto_mock = instance_double(Producto)
      cantidad = 5
      item_carrito = ItemCarrito.new(producto_mock, cantidad)
      carrito.agregar_item(item_carrito)
      expect(carrito.items).to eq [item_carrito]
    end
  end

  it 'debería responder a fecha de creación y actualización' do
    carrito = described_class.new
    expect(carrito).to respond_to(:updated_on, :created_on)
  end

  describe '#==' do
    let(:carrito1) { described_class.new }
    let(:carrito2) { described_class.new }

    before(:each) do
      [carrito1, carrito2].each do |carrito|
        producto = Producto.new('123', 'ejemplo', 100.0, 1)
        carrito.agregar_item(ItemCarrito.new(producto, 2))
      end
    end

    xit 'debería saber si es igual a otro' do
      expect(carrito1).to eq carrito2
    end
  end
end
