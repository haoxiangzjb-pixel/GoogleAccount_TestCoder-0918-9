# Julia script for basic array operations
# This script demonstrates sum and mean calculations on arrays

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional operations
array_length = length(arr)
println("Length of array: ", array_length)

# Calculate sum and mean for a 2D array
matrix = [1 2 3; 4 5 6; 7 8 9]
println("\nOriginal matrix:")
println(matrix)

matrix_sum = sum(matrix)
println("Sum of all matrix elements: ", matrix_sum)

matrix_mean = mean(matrix)
println("Mean of all matrix elements: ", matrix_mean)

# Using different array types
float_arr = [1.5, 2.7, 3.2, 4.8, 5.1]
println("\nFloat array: ", float_arr)
println("Sum of float array: ", sum(float_arr))
println("Mean of float array: ", mean(float_arr))

# Function to calculate sum and mean
function calculate_sum_mean(input_array)
    return sum(input_array), mean(input_array)
end

# Test the function
s, m = calculate_sum_mean([10, 20, 30, 40, 50])
println("\nUsing function on [10, 20, 30, 40, 50]:")
println("Sum: ", s)
println("Mean: ", m)