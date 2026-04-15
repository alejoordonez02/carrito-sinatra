# language: es
Característica: Operaciones de productos
  Antecedentes:
    Dado que no hay productos registrados

  Escenario: producto-1: Alta de producto
    Cuando creo un producto
    Entonces se le asigna un id

  @wip
  Escenario: producto-2: No se puede agregar un producto si no se especifica SKU
    Cuando creo un producto sin SKU
    Entonces la operacion termina en error
    Y me avisa que el SKU es mandatorio
