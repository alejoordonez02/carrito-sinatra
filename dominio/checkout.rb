class Checkout
  IVA = 1.21

  attr_reader :items_carrito, :subtotal

  def initialize(items_carrito, promo)
    @items_carrito = items_carrito
    @promo = promo
    @subtotal = @items_carrito.map(&:precio).sum
  end

  def total
    total = @subtotal * IVA
    total = @promo.aplicar_descuento(total) unless @promo.nil?
    total
  end
end
