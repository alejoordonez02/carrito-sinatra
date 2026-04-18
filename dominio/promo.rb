class Promo
  def initialize(codigo, descuento)
    @codigo = codigo
    @descuento = descuento
  end

  def aplicar_descuento(valor)
    (valor * (100 - @descuento)) / 100
  end
end
