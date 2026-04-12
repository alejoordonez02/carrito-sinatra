require 'spec_helper'
require_relative '../../dominio/sistema'
require_relative '../../dominio/usuario'
require_relative '../../persistencia/repositorio_usuarios'

describe Sistema do
  describe 'validaciones' do
    xit 'debería levantar error si el mail no es único' do
      repositorio_usuarios_mock = instance_double(RepositorioUsuarios)

      allow(repositorio_usuarios_mock).to receive(:save)
      allow(repositorio_usuarios_mock).to receive(:find_by_email).and_return(instance_double(Usuario))

      sistema = described_class.new(repositorio_usuarios_mock)
      expect { sistema.crear_usuario('un.mail@cualquiera.com', '12345678') }.to raise_error(UsuarioInvalido, 'el mail ingresado ya está en uso')
    end
  end
end
