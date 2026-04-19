Dado('que no hay promos registradas') do
  RepositorioPromos.new.delete_all
end

Dado('que no existe una promoción con el codigo {string}') do |string|
  # no hay nada que hacer
end

Dado('que existe el codigo {string} que da un {int} porciento de descuento') do |codigo, descuento|
  cuerpo_peticion = { codigo:, descuento: }.to_json
  @respuesta = Faraday.post('/promos', cuerpo_peticion, { 'Content-Type' => 'application/json' })
end

Cuando('agrego una promoción con el codigo {string}') do |codigo|
  @codigo = codigo
  @descuento = 25
  cuerpo_peticion = { codigo:, descuento: @descuento }.to_json
  @respuesta = Faraday.post('/promos', cuerpo_peticion, { 'Content-Type' => 'application/json' })
end

Cuando('hago checkout de mi carrito usando el codigo {string}') do |codigopromo|
  @respuesta = Faraday.get("/usuarios/#{@dni}/productos?codigopromo=#{codigopromo}")
end

Entonces('la promoción se crea exitosamente') do
  expect(@respuesta.status).to eq 201
  cuerpo_respuesta = JSON.parse(@respuesta.body)

  expect(cuerpo_respuesta['codigo']).to eq(@codigo)
  expect(cuerpo_respuesta['descuento']).to eq(@descuento)
end

Dado('que existe una promoción con el codigo {string}') do |codigo|
  cuerpo_peticion = { codigo:, descuento: 60 }.to_json
  @respuesta = Faraday.post('/promos', cuerpo_peticion, { 'Content-Type' => 'application/json' })
end

Entonces('me avisa que el codigo de promoción ya esta usado') do
  cuerpo_respuesta = JSON.parse(@respuesta.body)
  expect(cuerpo_respuesta['error']).to eq 'el código de promo ingresado ya está en uso'
end
