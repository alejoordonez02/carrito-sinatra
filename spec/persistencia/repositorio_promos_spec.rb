require 'integration_helper'
require_relative '../../dominio/promo'
# require_relative '../../persistencia/repositorio_promos'

describe 'RepositorioPromos', integration: true do
  let(:repositorio) { described_class.new }

  xit 'deberia guardar la promo con un id' do
    promo = Promo.new('codigo-ejemplo', 20)
    repositorio.save(promo)
    expect(promo.id).not_to be_nil
  end
end
