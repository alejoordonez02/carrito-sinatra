# language: es
Característica: Checkout de carrito de usuario
  Antecedentes:
      Dado que estoy registrado

  Escenario: checkout-1: Checkout de usuario con IVA
      Dado que mi carrito cuesta 1000 pesos
      Cuando hago checkout de mi carrito
      Entonces se me cobran 1210 pesos

  @wip
  Escenario: checkout-2: Checkout vacía el carrito
    Dado que tengo un carrito con productos
    Cuando hago checkout de mi carrito
    Entonces mi carrito se vacía

