# language: es
Característica: Operaciones de carrito

  @wip
  Escenario: carrito-1: Agregar un producto al carrito
    Dado que estoy registrado
    Y que mi carrito está vacio
    Cuando intento agregar "1" productos al carrito
    Entonces los productos se agregan correctamente al carrito
    Y mi carrito tiene "1" produtos
