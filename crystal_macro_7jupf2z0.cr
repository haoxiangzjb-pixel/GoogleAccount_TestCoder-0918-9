# Macro em Crystal para gerar métodos dinamicamente

# Define uma macro que gera métodos de acesso para propriedades
macro generate_methods(*names)
  {% for name in names %}
    # Gera um método getter
    def {{ name.id }}
      @{{ name.id }}
    end

    # Gera um método setter
    def {{ name.id }}=(value)
      @{{ name.id }} = value
    end

    # Gera um método que imprime o valor
    def print_{{ name.id }}
      puts "{{ name }}: #{@{{ name.id }}}"
    end
  {% end %}
end

# Define uma macro que cria métodos de cálculo
macro generate_calculations(*operations)
  {% for op in operations %}
    {% if op == :double %}
      def double(value)
        value * 2
      end
    {% elsif op == :triple %}
      def triple(value)
        value * 3
      end
    {% elsif op == :square %}
      def square(value)
        value ** 2
      end
    {% end %}
  {% end %}
end

# Classe de exemplo usando as macros
class Pessoa
  # Inicializa as variáveis de instância
  def initialize(@nome : String, @idade : Int32, @cidade : String)
  end

  # Usa a macro para gerar métodos para nome, idade e cidade
  generate_methods nome, idade, cidade

  # Usa a macro para gerar métodos de cálculo
  generate_calculations double, triple, square
end

# Demonstração do uso
puts "=== Demonstração de Macros em Crystal ==="
puts ""

# Cria uma instância de Pessoa
pessoa = Pessoa.new("João Silva", 30, "São Paulo")

# Usa os métodos gerados pela macro generate_methods
pessoa.nome = "Maria Santos"
pessoa.print_nome
pessoa.print_idade
pessoa.print_cidade

puts ""
puts "=== Métodos de Cálculo ==="
puts ""

# Usa os métodos gerados pela macro generate_calculations
puts "Double de 5: #{pessoa.double(5)}"
puts "Triple de 4: #{pessoa.triple(4)}"
puts "Square de 6: #{pessoa.square(6)}"

puts ""
puts "=== Macros geraram os seguintes métodos ==="
puts "- Getters: nome, idade, cidade"
puts "- Setters: nome=, idade=, cidade="
puts "- Print methods: print_nome, print_idade, print_cidade"
puts "- Calculation methods: double, triple, square"
