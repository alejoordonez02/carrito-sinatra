Dado('que no hay productos registrados') do
  RepositorioProductos.new.delete_all
end

Dado('que hay un producto con SKU {string}') do |sku|
  cuerpo_respuesta = { sku:, nombre: 'producto_ejemplo', precio_unitario: 1234 }.to_json
  @respuesta = Faraday.post('/productos', cuerpo_respuesta, { 'Content-Type' => 'application/json' })
end

Cuando('creo un producto') do
  request_body = { sku: '123-456-789', nombre: 'producto_ejemplo', precio_unitario: 1234 }.to_json
  @response = Faraday.post('/productos', request_body, { 'Content-Type' => 'application/json' })
end

Cuando('creo un producto sin SKU') do
  cuerpo_respuesta = { nombre: 'producto_ejemplo', precio_unitario: 1234 }.to_json
  @respuesta = Faraday.post('/productos', cuerpo_respuesta, { 'Content-Type' => 'application/json' })
end

Cuando('creo un producto sin nombre') do
  cuerpo_respuesta = { sku: '123-456-789', precio_unitario: 1234 }.to_json
  @respuesta = Faraday.post('/productos', cuerpo_respuesta, { 'Content-Type' => 'application/json' })
end

Cuando('creo un producto sin precio unitario') do
  cuerpo_respuesta = { sku: '123-456-789', nombre: 'producto_ejemplo' }.to_json
  @respuesta = Faraday.post('/productos', cuerpo_respuesta, { 'Content-Type' => 'application/json' })
end

Cuando('creo un nuevo producto con SKU {string}') do |sku|
  request_body = { sku:, nombre: 'producto_ejemplo', precio_unitario: 1234 }.to_json
  @respuesta = Faraday.post('/productos', request_body, { 'Content-Type' => 'application/json' })
end

Entonces('me avisa que el SKU es mandatorio') do
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['error']).to eq 'el sku es mandatorio'
end

Entonces('me avisa que el nombre es mandatorio') do
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['error']).to eq 'el nombre es mandatorio'
end

Entonces('me avisa que el precio unitario es mandatorio') do
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['error']).to eq 'el precio unitario es mandatorio'
end

Entonces('me avisa que el SKU ya esta en uso') do
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['error']).to eq 'el sku ingresado ya está en uso'
end
