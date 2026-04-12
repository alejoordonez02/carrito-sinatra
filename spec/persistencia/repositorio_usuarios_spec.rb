require 'integration_helper'
require_relative '../../dominio/usuario'
require_relative '../../persistencia/repositorio_usuarios'

describe RepositorioUsuarios, integration: true do
  it 'deberia guardar y asignar id si el usuario es nuevo' do
    dni = '44480134'
    juan = Usuario.new('juan@test.com', dni)
    described_class.new.save(juan)
    expect(juan.id).not_to be_nil
  end

  it 'debería guardar el DNI del usuario' do
    dni = '44480134'
    juan = Usuario.new('juan@test.com', dni)
    described_class.new.save(juan)
    expect(juan.dni).to eq(dni)
  end

  it 'deberia recuperar todos' do
    repositorio = described_class.new
    cantidad_de_usuarios_iniciales = repositorio.all.size
    juan = Usuario.new('juan@test.com', '44480134')
    repositorio.save(juan)
    expect(repositorio.all.size).to be(cantidad_de_usuarios_iniciales + 1)
  end
end
