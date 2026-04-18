require 'spec_helper'
# require_relative '../../dominio/promo'

describe 'Promo' do
  xit 'debería aplicar el descuento a un valor' do
    promo = described_class.new('codigo-ejemplo', 20)
    expect(promo.aplicar_descuento(100)).to eq 80
  end
end
