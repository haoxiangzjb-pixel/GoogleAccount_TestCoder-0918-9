# Load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace "data.csv" with the path to your actual CSV file
data <- read.csv("data.csv")

# Print the first few rows of the dataset
print("First 6 rows of the dataset:")
print(head(data))

# Print summary statistics for each column
print("Summary statistics:")
print(summary(data))

# Print the structure of the dataset
print("Dataset structure:")
print(str(data))

# Additional statistics
print("Dimensions of the dataset:")
print(dim(data))

print("Column names:")
print(names(data))