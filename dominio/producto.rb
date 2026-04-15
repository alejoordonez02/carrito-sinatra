class Producto
  attr_reader :sku, :nombre, :precio_unitario, :updated_on, :created_on
  attr_accessor :id

  def initialize(sku, nombre, precio_unitario, id = nil)
    @sku = sku
    @nombre = nombre
    @precio_unitario = precio_unitario
    @id = id
  end
end
