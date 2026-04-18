require_relative 'item_carrito'

class Carrito
  attr_reader :completado, :items, :updated_on, :created_on
  attr_accessor :id

  def initialize(id = nil)
    @id = id
    @completado = false
    @items = []
  end

  def agregar_item(item)
    @items << item
  end

  def ==(other)
    other.is_a?(Carrito) &&
      @completado == other.completado &&
      @items == other.items
  end
end
