# language: es
Característica: Promos para el carrito

  Escenario: promos-1: Creacion de promoción
    Dado que no existe una promoción con el codigo "promo1"
    Cuando agrego una promoción con el codigo "promo1"
    Entonces la promoción se crea exitosamente
