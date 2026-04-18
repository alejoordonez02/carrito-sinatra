require 'spec_helper'
require_relative '../../dominio/usuario'
require_relative '../../dominio/carrito'
require_relative '../../dominio/errores/usuario_invalido_error'

describe Usuario do
  let(:carrito) { instance_double(Carrito) }

  describe '#initialize' do
    it 'debería inicializarse con un carrito' do
      usuario = described_class.new('un@mail.com', '12345678', carrito, 1)

      expect(usuario).to respond_to(:carrito)
      expect(usuario.carrito).not_to be_nil
    end
  end

  describe '#agregar_producto_a_carrito' do
    it 'debería poder agregar un producto a su carrito' do
      usuario = described_class.new('un@mail.com', '12345678', carrito, 1)
      producto = instance_double(Producto)
      item_esperado = ItemCarrito.new(producto, 5)

      expect(carrito).to receive(:agregar_item).with(item_esperado)

      usuario.agregar_producto_a_carrito(producto, 5)
    end
  end

  describe '#==' do
    it 'debería saber si es igual a otro usuario' do
      usuario1 = described_class.new('un@mail.com', '12345678', carrito, 1)
      usuario2 = described_class.new('un@mail.com', '12345678', carrito, 1)

      expect(usuario1).to eq usuario2
    end
  end

  describe 'validaciones' do
    it 'debería levantar error si el mail no tiene formato válido' do
      expect { described_class.new('mailinvalido.com', '1234567', carrito, 1) }.to raise_error(UsuarioInvalidoError, 'el mail tiene un formato inválido')
    end

    it 'debería levantar error si el DNI tiene algún caracter no numérico' do
      expect { described_class.new('un@mail.com', 'abcdef', carrito, 1) }.to raise_error(UsuarioInvalidoError, 'el dni tiene un formato inválido')
    end

    it 'debería levantar error si el DNI no tiene 8 dígitos' do
      expect { described_class.new('un@mail.com', '1234567', carrito, 1) }.to raise_error(UsuarioInvalidoError, 'el dni tiene un formato inválido')
    end
  end

  it 'debería responder a items_carrito' do
    usuario = described_class.new('un@mail.com', '12345678', carrito, 1)
    expect(usuario).to respond_to(:items_carrito)
  end

  it 'debería poder cambiar el carrito' do
    usuario = described_class.new('un@mail.com', '12345678', carrito, 1)
    expect(usuario).to respond_to(:cambiar_carrito)
    carrito_esperado = instance_double(Carrito)

    usuario.cambiar_carrito(carrito_esperado)

    expect(usuario.carrito).to eq carrito_esperado
  end
end
