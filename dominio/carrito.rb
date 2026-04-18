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
end
