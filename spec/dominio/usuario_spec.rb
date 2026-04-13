require 'spec_helper'
require_relative '../../dominio/usuario'
require_relative '../../dominio/errores/usuario_invalido_error'

describe Usuario do
  describe '#==' do
    it 'debería saber si es igual a otro usuario' do
      usuario1 = described_class.new('un@mail.com', '12345678', 1)
      usuario2 = described_class.new('un@mail.com', '12345678', 1)

      expect(usuario1).to eq usuario2
    end
  end

  describe 'validaciones' do
    it 'debería levantar error si el mail no tiene formato válido' do
      expect { described_class.new('mailinvalido.com', '1234567', 1) }.to raise_error(UsuarioInvalidoError, 'el mail tiene un formato inválido')
    end

    it 'debería levantar error si el DNI tiene algún caracter no numérico' do
      expect { described_class.new('un@mail.com', 'abcdef', 1) }.to raise_error(UsuarioInvalidoError, 'el dni tiene un formato inválido')
    end

    it 'debería levantar error si el DNI no tiene 8 dígitos' do
      expect { described_class.new('un@mail.com', '1234567', 1) }.to raise_error(UsuarioInvalidoError, 'el dni tiene un formato inválido')
    end
  end
end
