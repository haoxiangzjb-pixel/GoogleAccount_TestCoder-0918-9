#include <iostream>

class Rectangulo {
private:
    double base;
    double altura;

public:
    // Constructor por defecto
    Rectangulo() : base(1.0), altura(1.0) {}

    // Constructor con parámetros
    Rectangulo(double b, double a) : base(b), altura(a) {}

    // Setter para la base
    void setBase(double b) {
        if (b > 0) {
            base = b;
        }
    }

    // Setter para la altura
    void setAltura(double a) {
        if (a > 0) {
            altura = a;
        }
    }

    // Getter para la base
    double getBase() const {
        return base;
    }

    // Getter para la altura
    double getAltura() const {
        return altura;
    }

    // Método para calcular el área
    double area() const {
        return base * altura;
    }

    // Método para calcular el perímetro
    double perimetro() const {
        return 2 * (base + altura);
    }
};

int main() {
    // Ejemplo de uso
    Rectangulo rect(5.0, 3.0);

    std::cout << "Rectángulo con base " << rect.getBase() 
              << " y altura " << rect.getAltura() << std::endl;
    std::cout << "Área: " << rect.area() << std::endl;
    std::cout << "Perímetro: " << rect.perimetro() << std::endl;

    return 0;
}
