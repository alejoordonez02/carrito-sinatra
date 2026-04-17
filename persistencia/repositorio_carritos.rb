require_relative './abstract_repository'
require_relative '../dominio/carrito'

class RepositorioCarritos < AbstractRepository
  self.table_name = :carritos
  self.model_class = 'Carrito'

  protected

  def load_object(_a_hash)
    Carrito.new
  end

  def changeset(carrito)
    {
      completado: carrito.completado
    }
  end
end
