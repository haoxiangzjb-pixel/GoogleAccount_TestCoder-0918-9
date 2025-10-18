# Julia script for basic array operations

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum
sum_result = sum(arr)
println("Sum of array elements: ", sum_result)

# Calculate mean
mean_result = mean(arr)
println("Mean of array elements: ", mean_result)

# Additional array operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Create a 2D array
matrix = [1 2 3; 4 5 6; 7 8 9]
println("2D array (matrix): ")
println(matrix)

# Sum of 2D array
matrix_sum = sum(matrix)
println("Sum of 2D array elements: ", matrix_sum)

# Mean of 2D array
matrix_mean = mean(matrix)
println("Mean of 2D array elements: ", matrix_mean)

println("Script completed successfully!")
