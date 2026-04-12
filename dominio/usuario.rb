class Usuario
  attr_reader :mail, :dni, :updated_on, :created_on
  attr_accessor :id

  def initialize(mail, dni, id = nil)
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
