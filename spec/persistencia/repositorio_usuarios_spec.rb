require 'integration_helper'
require_relative '../../dominio/usuario'
require_relative '../../persistencia/repositorio_usuarios'

describe RepositorioUsuarios, integration: true do
  let(:email) { 'juan@test.com'.freeze }
  let(:dni) { '44480134'.freeze }

  it 'deberia guardar y asignar id si el usuario es nuevo' do
    juan = Usuario.new(email, dni)
    described_class.new.save(juan)
    expect(juan.id).not_to be_nil
  end

  it 'debería guardar el DNI del usuario' do
    juan = Usuario.new(email, dni)
    described_class.new.save(juan)
    expect(juan.dni).to eq(dni)
  end

  it 'deberia recuperar todos' do
    repositorio = described_class.new
    cantidad_de_usuarios_iniciales = repositorio.all.size
    juan = Usuario.new(email, dni)
    repositorio.save(juan)
    expect(repositorio.all.size).to be(cantidad_de_usuarios_iniciales + 1)
  end

  xit 'debería recuperar usuario por email' do
    juan = Usuario.new(email, dni)
    repositorio = described_class.new
    repositorio.save(juan)
    expect(repositorio.find_by_email(juan.email)).to eq(juan)
  end
end
