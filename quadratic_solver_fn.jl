"""
Function to solve quadratic equations of the form ax² + bx + c = 0
Returns the roots of the equation as a tuple
"""
function solve_quadratic(a, b, c)
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real roots
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return (root1, root2)
    elseif discriminant == 0
        # One real root (repeated)
        root = -b / (2*a)
        return (root, root)
    else
        # Complex roots
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        return (complex(real_part, imaginary_part), complex(real_part, -imaginary_part))
    end
end

# Example usage:
println("Example: Solving x² - 5x + 6 = 0")
roots = solve_quadratic(1, -5, 6)
println("Roots: ", roots)

println("\nExample: Solving x² + 2x + 1 = 0")
roots = solve_quadratic(1, 2, 1)
println("Roots: ", roots)

println("\nExample: Solving x² + x + 1 = 0")
roots = solve_quadratic(1, 1, 1)
println("Roots: ", roots)