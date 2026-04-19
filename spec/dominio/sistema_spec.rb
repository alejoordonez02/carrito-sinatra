require 'spec_helper'
require_relative '../../dominio/sistema'
require_relative '../../dominio/usuario'
require_relative '../../dominio/producto'
require_relative '../../dominio/promo'
require_relative '../../dominio/item_carrito'
require_relative '../../persistencia/repositorio_usuarios'
require_relative '../../persistencia/repositorio_productos'
require_relative '../../persistencia/repositorio_promos'
require_relative '../../dominio/errores/usuario_invalido_error'
require_relative '../../dominio/errores/producto_invalido_error'
require_relative '../../dominio/errores/promo_invalida_error'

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
  let(:repositorio_promos_mock) do
    repositorio_promos_mock = instance_double(RepositorioPromos)
    allow(repositorio_promos_mock).to receive(:find_by_codigo)
    repositorio_promos_mock
  end
  let(:sistema) { described_class.new(repositorio_usuarios_mock, repositorio_productos_mock, repositorio_promos_mock) }

  describe '#crear_usuario' do
    it 'debería crear el usuario con un carrito' do
      usuario = sistema.crear_usuario('un.mail@cualquiera.com', '12345678')
      expect(usuario.carrito).not_to be_nil
    end

    describe '#agregar_producto_a_carrito_de_usuario' do # rubocop:disable RSpec/MultipleMemoizedHelpers
      let(:usuario_mock) { instance_double(Usuario) }
      let(:producto_mock) { instance_double(Producto) }

      before(:each) do
        allow(repositorio_usuarios_mock).to receive(:find_by_dni).and_return(usuario_mock)
        allow(repositorio_productos_mock).to receive(:find_by_sku).and_return(producto_mock)
      end

      it 'debería agregar un producto al carrito del usuario' do
        expect(usuario_mock).to receive(:agregar_producto_a_carrito).with(producto_mock, 5)
        sistema.agregar_producto_a_carrito_de_usuario('42822515', '123-456-789', 5)
      end

      it 'debería levantar error si el usuario no existe' do
        allow(repositorio_usuarios_mock).to receive(:find_by_dni).and_return(nil)
        expect { sistema.agregar_producto_a_carrito_de_usuario('12345678', '123-456-789', 5) }.to raise_error(UsuarioInvalidoError, 'el usuario no está registrado')
      end

      it 'debería levantar error si el producto no existe' do
        allow(repositorio_productos_mock).to receive(:find_by_sku).and_return(nil)
        expect { sistema.agregar_producto_a_carrito_de_usuario('12345678', '123-456-789', 5) }.to raise_error(ProductoInvalidoError, 'el producto no está registrado')
      end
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

  describe '#checkout_carrito_de_usuario' do
    let(:usuario_mock) do
      usuario_mock = instance_double(Usuario)
      allow(usuario_mock).to receive(:cambiar_carrito)

      usuario_mock
    end
    let(:repositorio_usuarios_mock) do
      repositorio_usuarios_mock = instance_double(RepositorioUsuarios)
      allow(repositorio_usuarios_mock).to receive(:save)
      allow(repositorio_usuarios_mock).to receive(:find_by_dni).and_return(usuario_mock)

      repositorio_usuarios_mock
    end

    before(:each) do
      item_carrito_mock = instance_double(ItemCarrito)
      allow(item_carrito_mock).to receive(:precio).and_return(100)
      allow(usuario_mock).to receive(:items_carrito).and_return([item_carrito_mock, item_carrito_mock])
    end

    it 'debería procesar el checkout del usuario' do
      iva = 1.21
      expect(sistema.checkout_carrito_de_usuario('44480134', nil).total).to eq(200 * iva)
    end

    it 'debería vaciar el carrito del usuario' do
      expect(usuario_mock).to receive(:cambiar_carrito)
      sistema.checkout_carrito_de_usuario('44480134', nil)
    end

    it 'debería aplicar promo si existe' do
      promo = Promo.new('codigo-ejemplo', 70)
      allow(repositorio_promos_mock).to receive(:find_by_codigo).and_return(promo)

      checkout = sistema.checkout_carrito_de_usuario('44480134', 'codigo-ejemplo')
      expect(checkout.total).to eq 72.6
    end
  end

  describe '#crear_promo' do # rubocop:disable RSpec/MultipleMemoizedHelpers
    let(:codigo_promo) { 'codigo_test' }
    let(:descuento) { 20 }

    before(:each) do
      allow(repositorio_promos_mock).to receive(:save)
    end

    it 'debería guardar la promo' do
      expect(repositorio_promos_mock).to receive(:save) do |promo|
        expect(promo.codigo).to eq codigo_promo
        expect(promo.descuento).to eq descuento
      end

      sistema.crear_promo(codigo_promo, descuento)
    end

    it 'debería levantar error si el código de promo ya está en uso' do
      allow(repositorio_promos_mock).to receive(:find_by_codigo).and_return(instance_double(Promo))
      expect { sistema.crear_promo('un-código', 20) }.to raise_error(PromoInvalidaError, 'el código de promo ya está en uso')
    end
  end
end
