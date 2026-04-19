require 'integration_helper'
require_relative '../../dominio/promo'
require_relative '../../persistencia/repositorio_promos'

describe RepositorioPromos, integration: true do
  let(:repositorio) { described_class.new }

  it 'deberia guardar la promo con un id' do
    promo = Promo.new('codigo-ejemplo', 20)
    repositorio.save(promo)
    expect(promo.id).not_to be_nil
  end

  it 'debería encontrar una promo por código' do
    codigo = 'codigo-ejemplo'
    promo_esperada = Promo.new(codigo, 20)
    repositorio.save(promo_esperada)

    promo_encontrada = repositorio.find_by_codigo(codigo)
    expect(promo_encontrada).to eq promo_esperada
  end
end
