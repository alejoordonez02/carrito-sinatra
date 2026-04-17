class ItemCarrito
  attr_reader :producto, :cantidad

  def initialize(producto, cantidad)
    @producto = producto
    @cantidad = cantidad
  end
end
