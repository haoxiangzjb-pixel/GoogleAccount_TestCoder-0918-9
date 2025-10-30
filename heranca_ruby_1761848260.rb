# Classe base (superclasse)
class Animal
  def initialize(nome)
    @nome = nome
  end

  def falar
    "O #{@nome} está fazendo um som"
  end

  def dormir
    "#{@nome} está dormindo"
  end
end

# Classe derivada (subclasse) que herda de Animal
class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)  # Chama o construtor da superclasse
    @raca = raca
  end

  # Sobrescrita do método falar da superclasse
  def falar
    "O cachorro #{@nome} da raça #{@raca} late: Au au!"
  end

  # Método adicional específico da subclasse
  def correr
    "#{@nome} está correndo"
  end
end

# Classe derivada (subclasse) que herda de Animal
class Gato < Animal
  def initialize(nome, cor)
    super(nome)  # Chama o construtor da superclasse
    @cor = cor
  end

  # Sobrescrita do método falar da superclasse
  def falar
    "O gato #{@nome} da cor #{@cor} mia: Miau!"
  end

  # Método adicional específico da subclasse
  def subir_arvore
    "#{@nome} está subindo na árvore"
  end
end

# Exemplo de uso
puts "=== Exemplo de Herança e Sobrescrita de Método em Ruby ==="
puts

cachorro = Cachorro.new("Rex", "Labrador")
puts cachorro.falar  # Método sobrescrito
puts cachorro.dormir # Método herdado
puts cachorro.correr # Método específico da subclasse
puts

gato = Gato.new("Mimi", "branco")
puts gato.falar      # Método sobrescrito
puts gato.dormir     # Método herdado
puts gato.subir_arvore # Método específico da subclasse