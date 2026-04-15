require_relative './abstract_repository'

class RepositorioProductos < AbstractRepository
  self.table_name = :productos
  self.model_class = 'Producto'

  protected

  def changeset(producto)
    {
      sku: producto.sku,
      nombre: producto.nombre,
      precio_unitario: producto.precio_unitario
    }
  end
end
