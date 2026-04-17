require 'integration_helper'
require_relative '../../dominio/usuario'
require_relative '../../dominio/carrito'
require_relative '../../persistencia/repositorio_usuarios'

describe RepositorioUsuarios, integration: true do # rubocop:disable RSpec/MultipleMemoizedHelpers
  let(:repositorio_carritos) do
    repositorio_carritos_mock = instance_double(RepositorioCarritos)
    allow(repositorio_carritos_mock).to receive(:save)
    repositorio_carritos_mock
  end
  let(:repositorio) { described_class.new(repositorio_carritos) }
  let(:mail) { 'juan@test.com'.freeze }
  let(:dni) { '44480134'.freeze }
  let(:carrito) { instance_double(Carrito) }
  let(:juan) { Usuario.new(mail, dni, carrito) }

  describe '#save' do # rubocop:disable RSpec/MultipleMemoizedHelpers
    it 'deberia guardar y asignar id si el usuario es nuevo' do
      repositorio.save(juan)
      expect(juan.id).not_to be_nil
    end

    it 'debería guardar el DNI del usuario' do
      repositorio.save(juan)
      expect(juan.dni).to eq(dni)
    end

    it 'debería guardar el carrito junto con el usuario' do
      expect(repositorio_carritos).to receive(:save)
      repositorio.save(juan)
    end
  end

  describe 'recuperar usuarios' do # rubocop:disable RSpec/MultipleMemoizedHelpers
    it 'deberia recuperar todos' do
      cantidad_de_usuarios_iniciales = repositorio.all.size
      repositorio.save(juan)
      expect(repositorio.all.size).to be(cantidad_de_usuarios_iniciales + 1)
    end

    it 'debería recuperar usuario por mail' do
      repositorio.save(juan)
      expect(repositorio.find_by_mail(juan.mail)).to eq(juan)
    end

    it 'debería recuperar usuario por dni' do
      repositorio.save(juan)
      expect(repositorio.find_by_dni(juan.dni)).to eq(juan)
    end

    xit 'debería recuperar el carrito del usuario' do
      expect(repositorio_carritos).to receive(:find)
      usuario = repositorio.find(juan.id)
      expect(usuario.carrito).not_to be_nil
    end
  end
end
