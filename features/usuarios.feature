# language: es
Característica: Operaciones de usuarios
  Antecedentes:
    Dado que no hay usuarios registrados

  Escenario: usuario-1: Alta de usuario
    Cuando creo un usuario
    Entonces se le asigna un id

  Escenario: usuario-2: Consulta de usuarios
    Dado que no existen usuario
    Cuando consulto los usuarios
    Entonces tengo un listado vacio

  Escenario: usuario-3: Consulta de un usuario recién creado tiene el mail correcto
    Dado que existe un usuario con mail "pedro@test.com"
    Cuando realizo la consulta de usuarios
    Entonces el usuario con mail "pedro@test.com" está en la lista

  Escenario: usuario-4: Consulta de un usuario recién creado tiene el DNI correcto
    Dado que existe un usuario con DNI "44480134"
    Cuando realizo la consulta de usuarios
    Entonces el usuario con DNI "44480134" está en la lista

  Escenario: usuario-5 Usuario se crea con mail único
    Dado que existe un usuario con mail "juan@test.com"
    Cuando me intento registrar con el mail "juan@test.com"
    Entonces la operación termina en error
    Y me avisa que el mail ya está en uso

  Escenario: usuario-6 Usuario se crea con DNI único
    Dado que existe un usuario con DNI "44480134"
    Cuando me intento registrar con el DNI "44480134"
    Entonces la operación termina en error
    Y me avisa que el DNI ya está en uso

  Escenario: usuario-7: DNI inválido
    Cuando me intento registrar con el DNI "abcde"
    Entonces la operación termina en error
    Y me avisa que el DNI tiene un formato inválido

  Escenario: usuario-8 Mail inválido
    Cuando me intento registrar con el mail "mailinvalido.com"
    Entonces la operación termina en error
    Y me avisa que el mail tiene un formato inválido

