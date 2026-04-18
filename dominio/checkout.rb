class Checkout
  IVA = 1.21

  attr_reader :subtotal

  def initialize(items_carrito, _promo)
    @subtotal = items_carrito.map(&:precio).sum
  end

  def total
    @subtotal * IVA
  end
end
