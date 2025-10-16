# Load CSV file and print summary statistics

# Specify the path to your CSV file
# Replace 'your_file.csv' with the actual path to your data file
csv_file <- "your_file.csv"

# Load the CSV file into a data frame
data <- read.csv(csv_file)

# Print the structure of the data frame
print("Data Structure:")
str(data)

# Print summary statistics for each column
print("Summary Statistics:")
summary(data)