# Julia script for basic array operations
using Statistics

# Function to calculate sum of array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate other basic statistics
function calculate_basic_stats(arr)
    println("Array: ", arr)
    println("Sum: ", calculate_sum(arr))
    println("Mean: ", calculate_mean(arr))
    println("Minimum: ", minimum(arr))
    println("Maximum: ", maximum(arr))
    println("Length: ", length(arr))
    println()
end

# Example arrays
arr1 = [1, 2, 3, 4, 5]
arr2 = [10, 20, 30, 40, 50]
arr3 = [2.5, 3.7, 1.2, 8.9, 5.1]

println("Basic Array Operations in Julia")
println("="^35)

# Perform operations on example arrays
calculate_basic_stats(arr1)
calculate_basic_stats(arr2)
calculate_basic_stats(arr3)

# Additional example with random array
println("Random Array Example:")
random_arr = rand(1:100, 10)  # Generate 10 random integers between 1 and 100
calculate_basic_stats(random_arr)