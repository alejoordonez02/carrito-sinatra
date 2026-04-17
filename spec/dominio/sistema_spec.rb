require 'spec_helper'
require_relative '../../dominio/sistema'
require_relative '../../dominio/usuario'
require_relative '../../dominio/producto'
require_relative '../../persistencia/repositorio_usuarios'
require_relative '../../persistencia/repositorio_productos'
require_relative '../../dominio/errores/usuario_invalido_error'
require_relative '../../dominio/errores/producto_invalido_error'

describe Sistema do
  let(:repositorio_usuarios_mock) do
    repositorio_usuarios_mock = instance_double(RepositorioUsuarios)

    allow(repositorio_usuarios_mock).to receive(:save)
    allow(repositorio_usuarios_mock).to receive(:find_by_mail).and_return(nil)
    allow(repositorio_usuarios_mock).to receive(:find_by_dni).and_return(nil)

    repositorio_usuarios_mock
  end
  let(:repositorio_productos_mock) do
    repositorio_productos_mock = instance_double(RepositorioProductos)
    allow(repositorio_productos_mock).to receive(:save)
    allow(repositorio_productos_mock).to receive(:find_by_sku).and_return(nil)

    repositorio_productos_mock
  end
  let(:sistema) { described_class.new(repositorio_usuarios_mock, repositorio_productos_mock) }

  describe '#crear_usuario' do
    xit 'debería crear el usuario con un carrito' do
      usuario = instance_double(Usuario)
      expect(usuario).to receive(:carrito=)
      sistema.crear_usuario(mail, dni)
    end

    it 'debería levantar error si el mail no es único' do
      allow(repositorio_usuarios_mock).to receive(:find_by_mail).and_return(instance_double(Usuario))
      expect { sistema.crear_usuario('un.mail@cualquiera.com', '12345678') }.to raise_error(UsuarioInvalidoError, 'el mail ingresado ya está en uso')
    end

    it 'debería levantar error si el dni no es único' do
      allow(repositorio_usuarios_mock).to receive(:find_by_dni).and_return(instance_double(Usuario))
      expect { sistema.crear_usuario('un.mail@cualquiera.com', '12345678') }.to raise_error(UsuarioInvalidoError, 'el dni ingresado ya está en uso')
    end

    describe '#crear_producto' do
      it 'debería guardar el producto en el repositorio' do
        expect(repositorio_productos_mock).to receive(:save)
        sistema.crear_producto('123-456-789', 'producto-ejemplo', 123)
      end

      it 'debería levantar error si el SKU no es único' do
        allow(repositorio_productos_mock).to receive(:find_by_sku).and_return(instance_double(Producto))
        expect { sistema.crear_producto('123-456-789', 'producto-ejemplo', 123) }.to raise_error(ProductoInvalidoError, 'el sku ingresado ya está en uso')
      end
    end
  end
end
