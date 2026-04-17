class ItemCarrito
  attr_reader :producto, :cantidad

  def initialize(producto, cantidad)
    @producto = producto
    @cantidad = cantidad
  end

  def ==(other)
    @producto == other.producto && @cantidad == other.cantidad
  end
end
