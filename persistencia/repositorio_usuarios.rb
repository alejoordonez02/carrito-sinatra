require_relative './abstract_repository'

class RepositorioUsuarios < AbstractRepository
  self.table_name = :usuarios
  self.model_class = 'Usuario'

  def find_by_mail(mail)
    row = dataset.first(mail:)
    load_object(row) unless row.nil?
  end

  def find_by_dni(dni)
    row = dataset.first(dni:)
    load_object(row) unless row.nil?
  end

  protected

  def load_object(a_hash)
    Usuario.new(a_hash[:mail], a_hash[:dni], a_hash[:id])
  end

  def changeset(usuario)
    {
      mail: usuario.mail,
      dni: usuario.dni
    }
  end
end
