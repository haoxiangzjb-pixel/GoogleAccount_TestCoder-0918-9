# Load CSV file and print summary statistics
# Read the CSV file (replace 'your_file.csv' with the actual file path)
data <- read.csv("your_file.csv")

# Print the structure of the data
str(data)

# Print summary statistics
summary(data)

# Print the first few rows
head(data)

# Additional statistics
print("Column names:")
print(names(data))

print("Dimensions:")
print(dim(data))