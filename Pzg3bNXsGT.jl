# Basic Array Operations in Julia

# Function to calculate sum of array elements
function array_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function array_mean(arr)
    return sum(arr) / length(arr)
end

# Function to calculate maximum value in array
function array_max(arr)
    return maximum(arr)
end

# Function to calculate minimum value in array
function array_min(arr)
    return minimum(arr)
end

# Function to calculate standard deviation
function array_std(arr)
    n = length(arr)
    mean_val = array_mean(arr)
    variance = sum((x - mean_val)^2 for x in arr) / n
    return sqrt(variance)
end

# Example usage
println("Basic Array Operations in Julia")
println("="^30)

# Create a sample array
sample_array = [1, 5, 3, 9, 2, 8, 4, 7, 6]

println("Sample array: ", sample_array)
println("Sum: ", array_sum(sample_array))
println("Mean: ", array_mean(sample_array))
println("Max: ", array_max(sample_array))
println("Min: ", array_min(sample_array))
println("Standard Deviation: ", round(array_std(sample_array), digits=2))

# Testing with another array
another_array = [10, 20, 30, 40, 50]
println("\nAnother array: ", another_array)
println("Sum: ", array_sum(another_array))
println("Mean: ", array_mean(another_array))
println("Max: ", array_max(another_array))
println("Min: ", array_min(another_array))
println("Standard Deviation: ", round(array_std(another_array), digits=2))