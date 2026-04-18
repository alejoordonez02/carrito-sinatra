class Checkout
  IVA = 1.21

  attr_reader :items_carrito, :subtotal

  def initialize(items_carrito, _promo)
    @items_carrito = items_carrito
    @subtotal = @items_carrito.map(&:precio).sum
  end

  def total
    @subtotal * IVA
  end
end
