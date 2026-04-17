class Carrito
  attr_reader :completado, :productos

  def initialize
    @completado = false
    @productos = []
  end
end
