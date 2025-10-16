# Load a CSV file and print summary statistics
# This script reads a CSV file and provides summary statistics

# Load the data from a CSV file
# Replace 'data.csv' with the path to your actual CSV file
data <- read.csv("data.csv")

# Print the structure of the dataset
print("Dataset Structure:")
str(data)

# Print summary statistics for each column
print("Summary Statistics:")
summary(data)

# Print dimensions of the dataset
print(paste("Dataset Dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))

# Print first few rows of the dataset
print("First 6 rows:")
head(data)