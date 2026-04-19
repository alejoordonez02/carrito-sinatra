# rubocop:disable all
require 'spec_helper'
require_relative '../config/configuration'

RSpec.configure do |config|
  config.before :suite do
    DB = Configuration.db
    Sequel.extension :migration
    logger = Configuration.logger
    db = Configuration.db
    db.loggers << logger
    Sequel::Migrator.run(db, 'db/migrations')
  end

  config.after :each do
    repositorio_productos = RepositorioProductos.new
    repositorio_items_carrito = RepositorioItemsCarrito.new(repositorio_productos)
    repositorio_carritos = RepositorioCarritos.new(repositorio_items_carrito)
    repositorio_usuarios = RepositorioUsuarios.new(repositorio_carritos)

    repositorio_items_carrito.delete_all
    repositorio_carritos.delete_all
    repositorio_usuarios.delete_all
    repositorio_productos.delete_all
    RepositorioPromos.new.delete_all
  end
end
