# Load a CSV file and print summary statistics

# Load the CSV file
# Replace 'data.csv' with the path to your CSV file
data <- read.csv("data.csv")

# Print the structure of the data
str(data)

# Print summary statistics
summary(data)

# Print the first few rows
head(data)

# Print dimensions of the dataset
print(paste("Dataset dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))