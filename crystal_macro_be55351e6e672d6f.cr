# Macro em Crystal para gerar métodos dinamicamente

# Macro que gera getters e setters para uma lista de propriedades
macro generate_accessors(*properties)
  {% for prop in properties %}
    def {{prop.id}}
      @{{prop.id}}
    end

    def {{prop.id}}=(value)
      @{{prop.id}} = value
    end
  {% end %}
end

# Macro que gera métodos de impressão para as propriedades
macro generate_print_methods(*properties)
  {% for prop in properties %}
    def print_{{prop.id}}
      puts "{{prop.id}}: #{@{{prop.id}}}"
    end
  {% end %}
end

# Macro que gera métodos de cálculo matemático
macro generate_calculations(*operations)
  {% for op in operations %}
    {% if op == :square %}
      def square(value)
        value * value
      end
    {% elsif op == :cube %}
      def cube(value)
        value * value * value
      end
    {% elsif op == :double %}
      def double(value)
        value * 2
      end
    {% elsif op == :triple %}
      def triple(value)
        value * 3
      end
    {% end %}
  {% end %}
end

# Classe de exemplo usando as macros
class Pessoa
  # Inicializa as variáveis de instância
  def initialize(@nome : String, @idade : Int32, @cidade : String)
  end

  # Gera getters e setters para nome, idade e cidade
  generate_accessors nome, idade, cidade

  # Gera métodos de impressão para cada propriedade
  generate_print_methods nome, idade, cidade

  # Gera métodos de cálculo
  generate_calculations square, cube, double, triple

  # Método que usa os métodos gerados
  def mostrar_info_completa
    puts "=== Informações da Pessoa ==="
    print_nome
    print_idade
    print_cidade
    puts "Nome ao quadrado (comprimento): #{square(@nome.size)}"
    puts "Idade ao cubo: #{cube(@idade)}"
    puts "Idade dobrada: #{double(@idade)}"
    puts "================================"
  end
end

# Demonstração do uso
puts "=== Demonstração das Macros em Crystal ===\n\n"

# Cria uma nova pessoa
pessoa = Pessoa.new("Carlos", 30, "São Paulo")

# Usa os getters gerados automaticamente
puts "Nome: #{pessoa.nome}"
puts "Idade: #{pessoa.idade}"
puts "Cidade: #{pessoa.cidade}\n\n"

# Usa os setters gerados automaticamente
pessoa.cidade = "Rio de Janeiro"
puts "Cidade atualizada: #{pessoa.cidade}\n\n"

# Usa os métodos de impressão gerados
pessoa.mostrar_info_completa

# Usa os métodos de cálculo gerados
puts "\n=== Métodos de Cálculo ==="
puts "5 ao quadrado: #{pessoa.square(5)}"
puts "3 ao cubo: #{pessoa.cube(3)}"
puts "10 dobrado: #{pessoa.double(10)}"
puts "7 triplicado: #{pessoa.triple(7)}"

puts "\n=== Macros executadas com sucesso! ==="
