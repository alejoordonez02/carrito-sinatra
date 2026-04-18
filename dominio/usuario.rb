require_relative 'errores/usuario_invalido_error'

class Usuario
  attr_reader :mail, :dni, :carrito, :updated_on, :created_on
  attr_accessor :id

  MAIL_VALIDO_REGEX = /\A[\w+\-.]+@[a-z\d-]+(\.[a-z]+)*\.[a-z]+\z/i
  DIGITOS_DNI = 8
  DNI_VALIDO_REGEX = /^\d{#{DIGITOS_DNI}}$/

  def initialize(mail, dni, carrito, id = nil)
    raise UsuarioInvalidoError, 'el mail tiene un formato inválido' unless mail.match?(MAIL_VALIDO_REGEX)
    raise UsuarioInvalidoError, 'el dni tiene un formato inválido' unless dni.match?(DNI_VALIDO_REGEX)

    @mail = mail
    @dni = dni
    @carrito = carrito
    @id = id
  end

  def agregar_producto_a_carrito(producto, cantidad)
    item_carrito = ItemCarrito.new(producto, cantidad)
    @carrito.agregar_item(item_carrito)
    item_carrito
  end

  def items_carrito
    @carrito.items
  end

  def cambiar_carrito(nuevo_carrito)
    @carrito = nuevo_carrito
  end

  def ==(other)
    other.is_a?(Usuario) &&
      @mail == other.mail &&
      @dni == other.dni &&
      @id == other.id
  end
end
