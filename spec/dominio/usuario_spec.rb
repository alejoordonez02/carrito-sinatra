require 'spec_helper'
require_relative '../../dominio/usuario'

describe Usuario do
  describe '#==' do
    xit 'debería saber si es igual a otro usuario' do
      usuario1 = described_class.new('un@mail.com', '12345678', 1)
      usuario2 = described_class.new('un@mail.com', '12345678', 1)

      expect(usuario1).to eq usuario2
    end
  end
end
