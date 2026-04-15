require_relative './abstract_repository'
require_relative '../dominio/producto'

class RepositorioProductos < AbstractRepository
  self.table_name = :productos
  self.model_class = 'Producto'

  protected

  def load_object(a_hash)
    Producto.new(a_hash[:sku], a_hash[:nombre], a_hash[:precio_unitario], a_hash[:id])
  end

  def changeset(producto)
    {
      sku: producto.sku,
      nombre: producto.nombre,
      precio_unitario: producto.precio_unitario
    }
  end
end
