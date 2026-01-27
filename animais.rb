class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "Som genérico"
  end

  def comer
    "#{@nome} está comendo."
  end
end

class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)
    @raca = raca
  end

  def fazer_som
    "Late: Au au!"
  end

  def brincar
    "#{@nome} está brincando."
  end
end

class Gato < Animal
  def initialize(nome, cor)
    super(nome)
    @cor = cor
  end

  def fazer_som
    "Miau! Miau!"
  end

  def arranhar
    "#{@nome} está arranhando o sofá."
  end
end

# Exemplo de uso
cachorro = Cachorro.new("Rex", "Pastor Alemão")
gato = Gato.new("Mingau", "Preto e Branco")

puts cachorro.fazer_som  # Late: Au au!
puts gato.fazer_som      # Miau! Miau!
puts cachorro.comer      # Rex está comendo.
puts gato.comer          # Mingau está comendo.
