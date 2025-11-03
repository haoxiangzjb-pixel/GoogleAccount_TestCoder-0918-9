# Classe base
class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "O animal faz um som"
  end

  def apresentar
    "Olá, eu sou #{@nome}"
  end
end

# Classe derivada com herança
class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)  # Chama o construtor da classe pai
    @raca = raca
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "O cachorro #{@nome} late: Au au!"
  end

  # Método adicional específico da classe derivada
  def mostrar_raca
    "A raça do #{@nome} é #{@raca}"
  end
end

# Exemplo de uso
puts "=== Exemplo de Herança e Sobrescrita em Ruby ==="

# Criando instâncias
animal_generico = Animal.new("Bicho")
cachorro = Cachorro.new("Rex", "Pastor Alemão")

# Usando métodos da classe base
puts animal_generico.apresentar
puts animal_generico.fazer_som

puts

# Usando métodos da classe derivada (com sobrescrita)
puts cachorro.apresentar
puts cachorro.fazer_som  # Este método foi sobrescrito
puts cachorro.mostrar_raca