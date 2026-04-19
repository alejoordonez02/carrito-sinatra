require_relative './abstract_repository'
require_relative '../dominio/promo'

class RepositorioPromos < AbstractRepository
  self.table_name = :promos
  self.model_class = 'Promo'

  protected

  def load_object(a_hash)
    Promo.new(a_hash[:codigo], a_hash[:descuento], a_hash[:id])
  end

  def changeset(promo)
    {
      codigo: promo.codigo,
      descuento: promo.descuento
    }
  end
end
