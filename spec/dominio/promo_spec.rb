require 'spec_helper'
require_relative '../../dominio/promo'

describe Promo do
  it 'debería aplicar el descuento a un valor' do
    promo = described_class.new('codigo-ejemplo', 20)
    expect(promo.aplicar_descuento(100)).to eq 80
  end

  describe '#==' do
    it 'debería saber si es igual a otro' do
      promo1 = described_class.new('codigo-ejemplo', 23)
      promo2 = described_class.new('codigo-ejemplo', 23)

      expect(promo1).to eq promo2
    end
  end
end
