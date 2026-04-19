require_relative 'usuario'
require_relative 'producto'
require_relative 'carrito'
require_relative 'errores/usuario_invalido_error'
require_relative 'errores/producto_invalido_error'
require_relative 'errores/promo_invalida_error'

class Sistema
  def initialize(repositorio_usuarios, repositorio_productos, repositorio_promos)
    @repositorio_usuarios = repositorio_usuarios
    @repositorio_productos = repositorio_productos
    @repositorio_promos = repositorio_promos
  end

  def crear_usuario(mail, dni)
    mail_existe = !@repositorio_usuarios.find_by_mail(mail).nil?
    raise UsuarioInvalidoError, 'el mail ingresado ya está en uso' if mail_existe

    dni_existe = !@repositorio_usuarios.find_by_dni(dni).nil?
    raise UsuarioInvalidoError, 'el dni ingresado ya está en uso' if dni_existe

    usuario = Usuario.new(mail, dni, Carrito.new)
    @repositorio_usuarios.save(usuario)
    usuario
  end

  def crear_producto(sku, nombre, precio_unitario)
    sku_existe = !@repositorio_productos.find_by_sku(sku).nil?
    raise ProductoInvalidoError, 'el sku ingresado ya está en uso' if sku_existe

    producto = Producto.new(sku, nombre, precio_unitario)
    @repositorio_productos.save(producto)
    producto
  end

  def crear_promo(codigo, descuento)
    promo_existe = !@repositorio_promos.find_by_codigo(codigo).nil?
    raise PromoInvalidaError, 'el código de promo ya está en uso' if promo_existe

    promo = Promo.new(codigo, descuento)
    @repositorio_promos.save(promo)
  end

  def agregar_producto_a_carrito_de_usuario(dni, sku, cantidad)
    usuario = @repositorio_usuarios.find_by_dni(dni)
    raise UsuarioInvalidoError, 'el usuario no está registrado' if usuario.nil?

    producto = @repositorio_productos.find_by_sku(sku)
    raise ProductoInvalidoError, 'el producto no está registrado' if producto.nil?

    item_carrito = usuario.agregar_producto_a_carrito(producto, cantidad)
    @repositorio_usuarios.save(usuario)

    item_carrito
  end

  def checkout_carrito_de_usuario(dni, codigo_promo)
    usuario = @repositorio_usuarios.find_by_dni(dni)
    promo = @repositorio_promos.find_by_codigo(codigo_promo)

    checkout = Checkout.new(usuario.items_carrito, promo)

    usuario.cambiar_carrito(Carrito.new)
    @repositorio_usuarios.save(usuario)

    checkout
  end

  def usuarios
    @repositorio_usuarios.all
  end
end
