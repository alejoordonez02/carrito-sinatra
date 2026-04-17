require 'spec_helper'
require_relative '../../dominio/carrito'

describe Carrito do
  describe '#initialize' do
    it 'debería inicializarse sin estar completado' do
      carrito = described_class.new
      expect(carrito).to respond_to(:completado)
      expect(carrito.completado).to be false
    end
  end
end
