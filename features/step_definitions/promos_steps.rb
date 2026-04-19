Dado('que no existe una promoción con el codigo {string}') do |string|
  # no hay nada que hacer
end

Cuando('agrego una promoción con el codigo {string}') do |codigo|
  @codigo = codigo
  @descuento = 25
  cuerpo_peticion = { codigo:, descuento: @descuento }.to_json
  @respuesta = Faraday.post('/promos', cuerpo_peticion, { 'Content-Type' => 'application/json' })
end

Entonces('la promoción se crea exitosamente') do
  expect(@respuesta.status).to eq 201
  cuerpo_respuesta = JSON.parse(@respuesta.body)

  expect(cuerpo_respuesta['codigo']).to eq(@codigo)
  expect(cuerpo_respuesta['descuento']).to eq(@descuento)
end
