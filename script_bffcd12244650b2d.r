# R script to load a CSV file and print summary statistics

# Load CSV file
# Replace 'data.csv' with the path to your CSV file
csv_file <- "data.csv"
data <- read.csv(csv_file)

# Print basic information about the dataset
cat("Dataset dimensions:", dim(data), "\n")
cat("Column names:", names(data), "\n\n")

# Print summary statistics
print(summary(data))

# Print structure of the dataset
cat("\nDataset structure:\n")
str(data)

# Additional statistics for numeric columns
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  cat("\nAdditional statistics for numeric columns:\n")
  numeric_data <- data[, numeric_cols, drop=FALSE]
  print(sapply(numeric_data, mean, na.rm=TRUE))
  print(sapply(numeric_data, sd, na.rm=TRUE))
}