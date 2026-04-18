require_relative './abstract_repository'
require_relative '../dominio/item_carrito'

class RepositorioItemsCarrito < AbstractRepository
  self.table_name = :items_carrito
  self.model_class = 'ItemCarrito'

  def initialize(repositorio_productos) # rubocop:disable Lint/MissingSuper
    @repositorio_productos = repositorio_productos
  end

  def guardar_con_carrito_id(item_carrito, carrito_id)
    dataset_item = find_dataset_by_id(item_carrito.id)
    changeset_con_carrito_id = changeset(item_carrito).merge(carrito_id:)

    if dataset_item.first
      dataset_item.update(changeset_con_carrito_id)
    else
      id = dataset_item.insert(changeset_con_carrito_id)
      item_carrito.id = id
    end
    item_carrito
  end

  def encontrar_todos_con_carrito_id(carrito_id)
    load_collection dataset.where(carrito_id:).all
  end

  protected

  def load_object(a_hash)
    producto = @repositorio_productos.find_by({ id: a_hash[:producto_id] })
    ItemCarrito.new(producto, a_hash[:cantidad], a_hash[:id])
  end

  def changeset(item_carrito)
    {
      producto_id: item_carrito.producto.id,
      cantidad: item_carrito.cantidad
    }
  end
end
