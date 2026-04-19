require 'sinatra'
require 'sinatra/json'
require 'sequel'
require 'sinatra/custom_logger'
require_relative './config/configuration'
require_relative './lib/version'
Dir[File.join(__dir__, 'dominio', '*.rb')].each { |file| require file }
Dir[File.join(__dir__, 'persistencia', '*.rb')].each { |file| require file }

CARPETA_VISTAS = 'vistas'.freeze
FILEPATH_RELATIVO_OPENAPI = './openapi.json'.freeze

configure do
  customer_logger = Configuration.logger
  DB = Configuration.db # rubocop:disable  Lint/ConstantDefinitionInBlock
  DB.loggers << customer_logger
  set :logger, customer_logger
  set :default_content_type, :json
  set :environment, ENV['APP_MODE'].to_sym
  set :views, File.join(__dir__, CARPETA_VISTAS)
  repositorio_promos = RepositorioPromos.new
  repositorio_productos = RepositorioProductos.new
  repositorio_items_carrito = RepositorioItemsCarrito.new(repositorio_productos)
  repositorio_carritos = RepositorioCarritos.new(repositorio_items_carrito)
  repositorio_usuarios = RepositorioUsuarios.new(repositorio_carritos)
  set :sistema, Sistema.new(repositorio_usuarios, repositorio_productos, repositorio_promos)
  customer_logger.info('Iniciando sistema...')
end

def habilitar_cors(response)
  response.headers['Access-Control-Allow-Origin'] = '*'
  response.headers['Access-Control-Allow-Methods'] = 'GET, POST, PUT, DELETE, OPTIONS'
  response.headers['Access-Control-Allow-Headers'] = 'Origin, Content-Type, Accept, Authorization'
end

before do
  habilitar_cors(response)

  if !request.body.nil? && request.body.size.positive?
    request.body.rewind
    @params = JSON.parse(request.body.read, symbolize_names: true)
  end
end

def sistema
  settings.sistema
end

options '*' do
  habilitar_cors(response)
  200
end

def servir_swagger
  erb :swagger
end

get '/version' do
  json({ version: Version.current })
end

post '/reset' do
  status 200
end

get '/usuarios' do
  logger.debug("GET /usuarios: #{@params}")
  usuarios = sistema.usuarios
  respuesta = []
  usuarios.map { |u| respuesta << { mail: u.mail, dni: u.dni, id: u.id } }
  status 200
  json(respuesta)
end

post '/usuarios' do
  logger.debug("POST /usuarios: #{@params}")
  usuario = sistema.crear_usuario(@params[:mail], @params[:dni])
  status 201
  { id: usuario.id, mail: usuario.mail, dni: usuario.dni }.to_json
rescue UsuarioInvalidoError => e
  halt 400, { 'error': e.message }.to_json
end

post '/productos' do
  logger.debug("POST /productos: #{@params}")
  producto = sistema.crear_producto(@params[:sku], @params[:nombre], @params[:precio_unitario])
  status 201
  { id: producto.id, sku: producto.sku, nombre: producto.nombre, precio_unitario: producto.precio_unitario }.to_json
rescue ProductoInvalidoError => e
  halt 400, { 'error': e.message }.to_json
end

post '/usuarios/:dni/productos' do
  logger.debug("POST /usuarios/#{@params['dni']}/productos: #{@params}")
  item_carrito = sistema.agregar_producto_a_carrito_de_usuario(@params['dni'], @params[:sku], @params[:cantidad])
  status 201
  { sku: item_carrito.sku, nombre: item_carrito.nombre, cantidad: item_carrito.cantidad }.to_json
rescue UsuarioInvalidoError, ProductoInvalidoError => e
  halt 400, { 'error': e.message }.to_json
end

get '/usuarios/:dni/productos' do
  logger.debug("GET /usuarios/#{@params['dni']}/productos: #{@params}")
  checkout = sistema.checkout_carrito_de_usuario(@params['dni'], @params[:codigopromo])
  items = []
  checkout.items_carrito.map { |item| items << { sku: item.sku, nombre: item.nombre, cantidad: item.cantidad } }
  status 200
  { carrito: items, subtotal: checkout.subtotal, total: checkout.total }.to_json
end

post '/promos' do
  logger.debug("POST /promos: #{@params}")
  promo = sistema.crear_promo(@params[:codigo], @params[:descuento])
  status 201
  { id: promo.id, codigo: promo.codigo, descuento: promo.descuento }.to_json
rescue PromoInvalidaError => e
  halt 400, { 'error': e.message }.to_json
end

get '/openapi.json' do
  status 200
  send_file File.join(__dir__, FILEPATH_RELATIVO_OPENAPI)
end

get '/swagger' do
  content_type 'text/html'
  status 200
  servir_swagger
end
