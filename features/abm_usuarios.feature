# language: es
Característica: ABM de usuarios
  Antecedentes:
    Dado que no hay usuarios registrados

  Escenario: user-1: Alta de usuario
    Cuando creo un usuario
    Entonces se le asigna un id

  Escenario: user-2: Consulta de usuarios
    Dado que no existen usuario
    Cuando consulto los usuarios
    Entonces tengo un listado vacio

  Escenario: user-3: Consulta de un usuario recién creado tiene el mail correcto
    Dado que existe un usuario con email "pedro@test.com"
    Cuando realizo la consulta de usuarios
    Entonces el usuario con email "pedro@test.com" está en la lista

  Escenario: user-4: Consulta de un usuario recién creado tiene el DNI correcto
    Dado que existe un usuario con DNI "44480134"
    Cuando realizo la consulta de usuarios
    Entonces el usuario con DNI "44480134" está en la lista

  @wip
  Escenario: user-5 Usuario se crea con email único
    Dado que existe un usuario con email "juan@test.com"
    Cuando me intento registrar con el email "juan@test.com"
    Entonces la operación termina en error
    Y me avisa que el mail ya está en uso
