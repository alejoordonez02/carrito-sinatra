require_relative './abstract_repository'
require_relative '../dominio/carrito'

class RepositorioCarritos < AbstractRepository
  self.table_name = :carritos
  self.model_class = 'Carrito'

  def initialize(repositorio_items_carrito) # rubocop:disable Lint/MissingSuper
    @repositorio_items_carrito = repositorio_items_carrito
  end

  def save(carrito)
    super(carrito)

    carrito.items.each do |item|
      @repositorio_items_carrito.guardar_con_carrito_id(item, carrito.id)
    end
  end

  protected

  def load_object(a_hash)
    carrito = Carrito.new(a_hash[:id])
    @repositorio_items_carrito.encontrar_todos_con_carrito_id(carrito.id).each do |item|
      carrito.agregar_item(item)
    end

    carrito
  end

  def changeset(carrito)
    {
      completado: carrito.completado
    }
  end
end
