class Usuario
  attr_reader :email, :dni, :updated_on, :created_on
  attr_accessor :id

  def initialize(email, dni, id = nil)
    @email = email
    @dni = dni
    @id = id
  end
end
