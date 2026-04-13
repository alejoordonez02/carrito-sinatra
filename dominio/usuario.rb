require_relative 'errores/usuario_invalido_error'

class Usuario
  attr_reader :mail, :dni, :updated_on, :created_on
  attr_accessor :id

  DIGITOS_DNI = 8
  DNI_VALIDO_REGEX = /^\d{#{DIGITOS_DNI}}$/

  def initialize(mail, dni, id = nil)
    raise UsuarioInvalidoError, 'el dni tiene un formato inválido' unless dni.match?(DNI_VALIDO_REGEX)

    @mail = mail
    @dni = dni
    @id = id
  end

  def ==(other)
    other.is_a?(Usuario) &&
      @mail == other.mail &&
      @dni == other.dni &&
      @id == other.id
  end
end
