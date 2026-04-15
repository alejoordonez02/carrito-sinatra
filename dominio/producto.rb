require_relative 'errores/producto_invalido_error'

class Producto
  attr_reader :sku, :nombre, :precio_unitario, :updated_on, :created_on
  attr_accessor :id

  def initialize(sku, nombre, precio_unitario, id = nil)
    raise ProductoInvalidoError, 'el sku es mandatorio' if sku.nil?
    raise ProductoInvalidoError, 'el nombre es mandatorio' if nombre.nil?
    raise ProductoInvalidoError, 'el precio unitario es mandatorio' if precio_unitario.nil?

    @sku = sku
    @nombre = nombre
    @precio_unitario = precio_unitario
    @id = id
  end

  def ==(other)
    other.is_a?(Producto) &&
      @sku == other.sku &&
      @nombre == other.nombre &&
      @precio_unitario == other.precio_unitario &&
      @id == other.id
  end
end
