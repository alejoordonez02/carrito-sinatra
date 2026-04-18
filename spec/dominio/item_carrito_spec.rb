require 'integration_helper'
require_relative '../../dominio/item_carrito'
require_relative '../../dominio/producto'

describe ItemCarrito do
  describe '#initialize' do
    it 'debería inicializarse con un producto' do
      producto_mock = instance_double(Producto)
      item_carrito = described_class.new(producto_mock, 1)

      expect(item_carrito.producto).to eq producto_mock
    end

    it 'debería inicializarse con una cantidad' do
      cantidad = 5
      item_carrito = described_class.new(instance_double(Producto), cantidad)

      expect(item_carrito.cantidad).to eq cantidad
    end
  end

  describe 'validaciones' do
    let(:sku) { '123-456-789' }
    let(:nombre) { 'nombre-ejemplo' }
    let(:producto_mock) do
      producto_mock = instance_double(Producto)
      allow(producto_mock).to receive(:sku).and_return(sku)
      allow(producto_mock).to receive(:nombre).and_return(nombre)

      producto_mock
    end

    it 'debería responder a sku y nombre' do
      item_carrito = described_class.new(producto_mock, 5)
      expect(item_carrito).to respond_to(:sku, :nombre)
      expect(item_carrito.sku).to eq sku
      expect(item_carrito.nombre).to eq nombre
    end
  end

  describe '#precio' do
    let(:precio_unitario) { 50 }
    let(:producto_mock) do
      producto_mock = instance_double(Producto)
      allow(producto_mock).to receive(:precio_unitario).and_return(precio_unitario)

      producto_mock
    end

    it 'debería calcular el precio unitario por la cantidad' do
      cantidad = 5
      item_carrito = described_class.new(producto_mock, cantidad)

      expect(item_carrito.precio).to eq 250
    end
  end

  describe '#==' do
    it 'debería saber si es igual a otro' do
      producto_mock = instance_double(Producto)
      item_carrito1 = described_class.new(producto_mock, 5)
      item_carrito2 = described_class.new(producto_mock, 5)
      expect(item_carrito1).to eq item_carrito2
    end
  end
end
