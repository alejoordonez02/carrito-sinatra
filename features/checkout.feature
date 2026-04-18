# language: es
Característica: Checkout de carrito de usuario

  @wip
  Escenario: checkout-1: Checkout de usuario con IVA
      Dado que estoy registrado
      Y que mi carrito cuesta 1000 pesos
      Cuando hago checkout de mi carrito
      Entonces ese me cobran 1210 pesos

