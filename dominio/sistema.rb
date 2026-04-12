require_relative 'usuario'
require_relative 'errores/usuario_invalido_error'

class Sistema
  def initialize(repositorio_usuarios)
    @repositorio_usuarios = repositorio_usuarios
  end

  def crear_usuario(mail, dni)
    usuario_existente = @repositorio_usuarios.find_by_mail(mail)
    raise UsuarioInvalidoError, 'el mail ingresado ya está en uso' unless usuario_existente.nil?

    usuario = Usuario.new(mail, dni)
    @repositorio_usuarios.save(usuario)
    usuario
  end

  def usuarios
    @repositorio_usuarios.all
  end
end
