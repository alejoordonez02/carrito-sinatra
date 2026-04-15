# language: es
Característica: Operaciones de productos
  Antecedentes:
    Dado que no hay productos registrados

  Escenario: producto-1: Alta de producto
    Cuando creo un producto
    Entonces se le asigna un id

  Escenario: producto-2: No se puede agregar un producto si no se especifica SKU
    Cuando creo un producto sin SKU
    Entonces la operación termina en error
    Y me avisa que el SKU es mandatorio

  Escenario: producto-3: No se puede agregar un producto si no se especifica nombre
    Cuando creo un producto sin nombre
    Entonces la operación termina en error
    Y me avisa que el nombre es mandatorio

  Escenario: producto-4: No se puede agregar un producto si no se especifica precio unitario
    Cuando creo un producto sin precio unitario
    Entonces la operación termina en error
    Y me avisa que el precio unitario es mandatorio

  @wip
  Escenario: producto-5: No se puede agregar producto si el SKU ya está en uso
    Dado que hay un producto con SKU "123-456-456"
    Cuando creo un nuevo producto con SKU "123-456-456"
    Entonces la operación termina en error
    Y me avisa que el SKU ya esta en uso

