DNI_FALLBACK = '44480134'.freeze

Dado('que estoy registrado') do
  @dni = '44480134'
  request_body = { mail: 'juan@test.com', dni: @dni }.to_json
  Faraday.post('/usuarios', request_body, { 'Content-Type' => 'application/json' })
end

Dado('que mi carrito está vacio') do
  # Nada que hacer
end

Cuando('intento agregar {int} productos al carrito') do |cantidad|
  @sku = '123-456-789'
  @nombre = 'producto_ejemplo'
  request_body = { sku: @sku, nombre: @nombre, precio_unitario: 1234 }.to_json
  Faraday.post('/productos', request_body, { 'Content-Type' => 'application/json' })

  request_body = { sku: @sku, cantidad: }.to_json
  @respuesta = Faraday.post("/usuarios/#{@dni.nil? ? DNI_FALLBACK : @dni}/productos", request_body, { 'Content-Type' => 'application/json' })
end

Entonces('los productos se agregan correctamente al carrito') do
  expect(@respuesta.status).to eq 201
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['sku']).to eq @sku
end

Entonces('mi carrito tiene {int} produtos') do |cantidad|
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['cantidad']).to eq cantidad
end

Dado('que no estoy registrado') do
  # no hay que hacer nada
end

Dado('que no hay un producto con SKU {string}') do |sku|
  # no hay que hacer nada
end

Cuando('intento agregar {int} productos con SKU {string} a mi carrito') do |cantidad, sku|
  request_body = { sku:, cantidad: }.to_json
  @respuesta = Faraday.post("/usuarios/#{@dni}/productos", request_body, { 'Content-Type' => 'application/json' })
end

Entonces('me avisa que no estoy registrado') do
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['error']).to eq 'el usuario no está registrado'
end

Entonces('me avisa que el producto no existe') do
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['error']).to eq 'el sku de producto no está registrado'
end
