class Carrito
  attr_reader :completado, :productos, :updated_on, :created_on
  attr_accessor :id

  def initialize(id = nil)
    @id = id
    @completado = false
    @productos = []
  end
end
