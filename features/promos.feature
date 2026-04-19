# language: es
Característica: Promos para el carrito
  Antecedentes:
    Dado que no hay promos registradas

  Escenario: promos-1: Creacion de promoción
    Dado que no existe una promoción con el codigo "promo1"
    Cuando agrego una promoción con el codigo "promo1"
    Entonces la promoción se crea exitosamente

  Escenario: promos-2: Aplicar codigo de promoción en checkout
      Dado que estoy registrado
      Y que existe el codigo "promo1" que da un 20 porciento de descuento
      Y que mi carrito cuesta 1000 pesos
      Cuando hago checkout de mi carrito usando el codigo "promo1"
      Entonces se me cobran 968 pesos

  @wip
  Escenario: promos-3: Codigo de promoción ya usado
    Dado que existe una promoción con el codigo "promo1"
    Cuando agrego una promoción con el codigo "promo1"
    Entonces la operación termina en error
    Y me avisa que el codigo de promoción ya esta usado
