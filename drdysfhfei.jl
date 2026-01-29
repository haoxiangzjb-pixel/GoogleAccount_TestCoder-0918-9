"""
Решение квадратного уравнения ax² + bx + c = 0

Возвращает кортеж (x1, x2) с корнями уравнения.
Если дискриминант отрицательный, возвращает комплексные корни.
Если a = 0, решает линейное уравнение.
"""
function solve_quadratic(a, b, c)
    if a == 0
        # Линейное уравнение bx + c = 0
        if b == 0
            return "Нет решений (уравнение вырожденное)"
        end
        return -c / b
    end
    
    # Вычисляем дискриминант
    D = b^2 - 4*a*c
    
    if D > 0
        # Два действительных корня
        x1 = (-b + sqrt(D)) / (2*a)
        x2 = (-b - sqrt(D)) / (2*a)
        return (x1, x2)
    elseif D == 0
        # Один действительный корень
        x = -b / (2*a)
        return (x, x)
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imag_part = sqrt(-D) / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return (x1, x2)
    end
end

# Примеры использования:
# println(solve_quadratic(1, -3, 2))  # x² - 3x + 2 = 0 → корни 1 и 2
# println(solve_quadratic(1, 2, 5))   # x² + 2x + 5 = 0 → комплексные корни
