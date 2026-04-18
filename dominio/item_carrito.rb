class ItemCarrito
  attr_reader :carrito_id, :producto, :cantidad
  attr_accessor :id

  def initialize(producto, cantidad, id = nil)
    @producto = producto
    @cantidad = cantidad
    @id = id
  end

  def ==(other)
    @producto == other.producto && @cantidad == other.cantidad
  end
end
