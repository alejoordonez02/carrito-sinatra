class Promo
  attr_reader :codigo, :descuento, :updated_on, :created_on
  attr_accessor :id

  def initialize(codigo, descuento, id = nil)
    @codigo = codigo
    @descuento = descuento
    @id = id
  end

  def aplicar_descuento(valor)
    (valor * (100 - @descuento)) / 100
  end

  def ==(other)
    @codigo == other.codigo && @descuento == other.descuento
  end
end
