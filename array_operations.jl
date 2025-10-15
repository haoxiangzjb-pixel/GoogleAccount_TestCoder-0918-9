# Julia script for basic array operations
using Statistics

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate other basic statistics
function calculate_min(arr)
    return minimum(arr)
end

function calculate_max(arr)
    return maximum(arr)
end

function calculate_std(arr)
    return std(arr)
end

# Example usage
println("Basic Array Operations in Julia")
println("--------------------------------")

# Create a sample array
sample_array = [1, 5, 3, 9, 2, 8, 4, 7, 6, 10]
println("Sample array: ", sample_array)

# Calculate and display results
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Min: ", calculate_min(sample_array))
println("Max: ", calculate_max(sample_array))

# Additional example with different array
random_array = rand(1:100, 15)  # Generate 15 random integers between 1 and 100
println("\nRandom array: ", random_array)
println("Sum: ", calculate_sum(random_array))
println("Mean: ", calculate_mean(random_array))
println("Standard Deviation: ", calculate_std(random_array))