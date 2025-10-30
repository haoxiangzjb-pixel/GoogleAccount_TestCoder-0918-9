#include <iostream>
#include <string>

// Classe base
class Animal {
protected:
    std::string nome;
    int idade;

public:
    // Construtor da classe base
    Animal(const std::string& n, int i) : nome(n), idade(i) {
        std::cout << "Construindo Animal: " << nome << std::endl;
    }

    // Método virtual para demonstrar polimorfismo
    virtual void fazerSom() {
        std::cout << nome << " está fazendo um som genérico." << std::endl;
    }

    // Método para obter informações
    void mostrarInfo() {
        std::cout << "Nome: " << nome << ", Idade: " << idade << " anos" << std::endl;
    }

    // Destrutor virtual para garantir limpeza adequada
    virtual ~Animal() {
        std::cout << "Destruindo Animal: " << nome << std::endl;
    }
};

// Classe derivada
class Cachorro : public Animal {
private:
    std::string raca;

public:
    // Construtor da classe derivada
    Cachorro(const std::string& n, int i, const std::string& r) 
        : Animal(n, i), raca(r) {
        std::cout << "Construindo Cachorro: " << nome << std::endl;
    }

    // Sobrescrita do método da classe base
    void fazerSom() override {
        std::cout << nome << " está latindo: Au au!" << std::endl;
    }

    // Método específico da classe derivada
    void mostrarRaca() {
        std::cout << "Raça: " << raca << std::endl;
    }

    // Destrutor
    ~Cachorro() {
        std::cout << "Destruindo Cachorro: " << nome << std::endl;
    }
};

// Classe derivada adicional para demonstração
class Gato : public Animal {
private:
    bool castrado;

public:
    // Construtor da classe derivada
    Gato(const std::string& n, int i, bool c) 
        : Animal(n, i), castrado(c) {
        std::cout << "Construindo Gato: " << nome << std::endl;
    }

    // Sobrescrita do método da classe base
    void fazerSom() override {
        std::cout << nome << " está miando: Miau!" << std::endl;
    }

    // Método específico da classe derivada
    void mostrarCastracao() {
        std::cout << "Castrado: " << (castrado ? "Sim" : "Não") << std::endl;
    }

    // Destrutor
    ~Gato() {
        std::cout << "Destruindo Gato: " << nome << std::endl;
    }
};

int main() {
    std::cout << "=== Demonstração de Herança em C++ ===" << std::endl;

    // Criando objetos das classes
    Cachorro dog("Rex", 3, "Labrador");
    Gato cat("Mingau", 2, true);

    std::cout << std::endl;

    // Chamando métodos das classes
    dog.mostrarInfo();
    dog.fazerSom();
    dog.mostrarRaca();

    std::cout << std::endl;

    cat.mostrarInfo();
    cat.fazerSom();
    cat.mostrarCastracao();

    std::cout << std::endl;

    // Demonstração de polimorfismo com ponteiros
    std::cout << "=== Demonstração de Polimorfismo ===" << std::endl;
    Animal* animais[] = {new Cachorro("Bobby", 4, "Poodle"), 
                         new Gato("Felix", 1, false)};

    for (int i = 0; i < 2; i++) {
        animais[i]->fazerSom();  // Chamada virtual - comportamento polimórfico
        delete animais[i];       // Libera memória
    }

    return 0;
}