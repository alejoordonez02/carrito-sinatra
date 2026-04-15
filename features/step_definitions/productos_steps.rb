Dado('que no hay productos registrados') do
  RepositorioProductos.new.delete.all
end

Cuando('creo un producto') do
  request_body = { sku: '123-456-789', nombre: 'producto_ejemplo', precio_unitario: 1234 }
  @response = Faraday.post('/usuarios', request_body, { 'Content-Type' => 'application/json' })
end
