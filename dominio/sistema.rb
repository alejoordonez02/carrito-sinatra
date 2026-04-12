require_relative 'usuario'
require_relative 'errores/usuario_invalido_error'

class Sistema
  def initialize(repositorio_usuarios)
    @repositorio_usuarios = repositorio_usuarios
  end

  def crear_usuario(email, dni)
    usuario_existente = @repositorio_usuarios.find_by_email(email)
    raise UsuarioInvalidoError, 'el mail ingresado ya está en uso' unless usuario_existente.nil?

    usuario = Usuario.new(email, dni)
    @repositorio_usuarios.save(usuario)
    usuario
  end

  def usuarios
    @repositorio_usuarios.all
  end
end
