require_relative './abstract_repository'

class RepositorioUsuarios < AbstractRepository
  self.table_name = :usuarios
  self.model_class = 'Usuario'

  def initialize(repositorio_carritos) # rubocop:disable Lint/MissingSuper
    @repositorio_carritos = repositorio_carritos
  end

  def save(usuario)
    super(usuario)
    @repositorio_carritos.save(usuario.carrito)
  end

  def find_by_mail(mail)
    find_by(mail:)
  end

  def find_by_dni(dni)
    find_by(dni:)
  end

  protected

  def load_object(a_hash)
    carrito = @repositorio_carritos.find_by({ id: a_hash[:carrito_id] })
    Usuario.new(a_hash[:mail], a_hash[:dni], carrito, a_hash[:id])
  end

  def changeset(usuario)
    {
      mail: usuario.mail,
      dni: usuario.dni,
      carrito_id: usuario.carrito.id
    }
  end
end
