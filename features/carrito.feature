# language: es
Característica: Operaciones de carrito

  Escenario: carrito-1: Agregar un producto al carrito
    Dado que estoy registrado
    Y que mi carrito está vacio
    Cuando intento agregar 1 productos al carrito
    Entonces los productos se agregan correctamente al carrito
    Y mi carrito tiene 1 produtos

  @wip
  Escenario: carrito-2: Usuario no registrado
    Dado que no estoy registrado
    Y que hay un producto con SKU "1234"
    Cuando intento agregar 5 productos con SKU "1234" a mi carrito
    Entonces la operación termina en error
    Y me avisa que no estoy registrado
