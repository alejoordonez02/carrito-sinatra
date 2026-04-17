require 'spec_helper'

describe 'Carrito' do
  describe '#initialize' do
    xit 'debería inicializarse sin estar completado' do
      carrito = described_class.new
      expect(carrito).to respond_to(:completado)
      expect(carrito.completado).to be false
    end
  end
end
