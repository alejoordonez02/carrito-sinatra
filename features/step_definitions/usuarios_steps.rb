Dado('que no hay usuarios registrados') do
  repositorio_productos = RepositorioProductos.new
  repositorio_items_carrito = RepositorioItemsCarrito.new(repositorio_productos)
  repositorio_carritos = RepositorioCarritos.new(repositorio_items_carrito)
  repositorio_usuarios = RepositorioUsuarios.new(repositorio_carritos)

  repositorio_items_carrito.delete_all
  repositorio_carritos.delete_all
  repositorio_usuarios.delete_all
  repositorio_productos.delete_all
end

Cuando(/^creo un usuario$/) do
  request_body = { mail: 'juan@test.com', dni: '44480134' }.to_json
  @response = Faraday.post('/usuarios', request_body, { 'Content-Type' => 'application/json' })
end

Entonces(/^se le asigna un id$/) do
  parsed_response = JSON.parse(@response.body)
  id = parsed_response['id']
  expect(id.to_i).to be > 0
end

Cuando(/^que no existen usuario$/) do
  # nada que hacer aqui
end

Cuando(/^consulto los usuarios$/) do
  @response = Faraday.get('/usuarios')
end

Entonces(/^tengo un listado vacio$/) do
  parsed_response = JSON.parse(@response.body)
  expect(parsed_response)
end

Dado('que existe un usuario con mail {string}') do |mail|
  request_body = { mail:, dni: '44480135' }.to_json
  Faraday.post('/usuarios', request_body, { 'Content-Type' => 'application/json' })
end

Dado('que existe un usuario con DNI {string}') do |dni|
  request_body = { mail: 'pedro@test.com', dni: }.to_json
  Faraday.post('/usuarios', request_body, { 'Content-Type' => 'application/json' })
end

Cuando('realizo la consulta de usuarios') do
  @response = Faraday.get('/usuarios')
end

Entonces('el usuario con mail {string} está en la lista') do |mail|
  parsed_response = JSON.parse(@response.body)
  expect(parsed_response).to include(a_hash_including('mail' => mail))
end

Entonces('el usuario con DNI {string} está en la lista') do |dni|
  parsed_response = JSON.parse(@response.body)
  expect(parsed_response).to include(a_hash_including('dni' => dni))
end

Cuando('me intento registrar con el mail {string}') do |mail|
  request_body = { mail:, dni: '24480139' }.to_json
  @respuesta = Faraday.post('/usuarios', request_body, { 'Content-Type' => 'application/json' })
end

Entonces('la operación termina en error') do
  expect(@respuesta).not_to be_successful
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['error']).not_to be_nil
end

Entonces('me avisa que el mail ya está en uso') do
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['error']).to eq 'el mail ingresado ya está en uso'
end

Cuando('me intento registrar con el DNI {string}') do |dni|
  request_body = { mail: 'ricardo@test.com', dni: }.to_json
  @respuesta = Faraday.post('/usuarios', request_body, { 'Content-Type' => 'application/json' })
end

Entonces('me avisa que el DNI ya está en uso') do
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['error']).to eq 'el dni ingresado ya está en uso'
end

Entonces('me avisa que el mail tiene un formato inválido') do
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['error']).to eq 'el mail tiene un formato inválido'
end

Entonces('me avisa que el DNI tiene un formato inválido') do
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['error']).to eq 'el dni tiene un formato inválido'
end
