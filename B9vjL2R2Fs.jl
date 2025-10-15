# Julia script to create a matrix and perform transpose operation

# Create a sample matrix (3x3)
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix:")
display(matrix)

# Perform transpose operation
transposed_matrix = transpose(matrix)

println("\nTransposed matrix:")
display(transposed_matrix)

# Alternative way to transpose using the ' operator
transposed_matrix_alt = matrix'

println("\nTransposed matrix using ' operator:")
display(transposed_matrix_alt)

# Create another example with a different matrix
println("\n--- Another example ---")
matrix2 = [1 4 7 10; 2 5 8 11]

println("Original matrix2:")
display(matrix2)

println("\nTransposed matrix2:")
display(transpose(matrix2))