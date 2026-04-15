Dado('que no hay productos registrados') do
  RepositorioProductos.new.delete_all
end

Cuando('creo un producto') do
  request_body = { sku: '123-456-789', nombre: 'producto_ejemplo', precio_unitario: 1234 }.to_json
  @response = Faraday.post('/productos', request_body, { 'Content-Type' => 'application/json' })
end
