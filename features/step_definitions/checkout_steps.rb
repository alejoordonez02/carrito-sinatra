Dado('que mi carrito cuesta {float} pesos') do |precio|
  @cantidad = 2
  @sku = '123-456-789'
  cuerpo_request = { sku: @sku, nombre: 'producto_ejemplo', precio_unitario: precio / @cantidad }.to_json
  Faraday.post('/productos', cuerpo_request, { 'Content-Type' => 'application/json' })

  request_body = { sku: @sku, cantidad: @cantidad }.to_json
  Faraday.post("/usuarios/#{@dni}/productos", request_body, { 'Content-Type' => 'application/json' })
end

Cuando('hago checkout de mi carrito') do
  @respuesta = Faraday.get("/usuarios/#{@dni}/productos")
end

Entonces('se me cobran {float} pesos') do |total|
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['total']).to eq total
end
