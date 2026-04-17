class Carrito
  attr_reader :completado, :productos, :updated_on, :created_on

  def initialize
    @completado = false
    @productos = []
  end
end
