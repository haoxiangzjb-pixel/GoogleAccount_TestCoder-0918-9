# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: You'll need to specify the correct path to your CSV file
csv_file <- "data.csv"  # Change this to your actual file path
data <- read.csv(csv_file)

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print structure of the data
print("Data Structure:")
print(str(data))

# Print first few rows
print("First 6 rows:")
print(head(data))

# If the dataset is numeric, calculate additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Additional statistics for numeric columns:")
  numeric_data <- data[numeric_cols]
  print(paste("Number of observations:", nrow(numeric_data)))
  print(paste("Number of numeric variables:", ncol(numeric_data)))
  
  # Calculate means for numeric columns
  means <- sapply(numeric_data, mean, na.rm = TRUE)
  print("Means for numeric columns:")
  print(means)
  
  # Calculate standard deviations for numeric columns
  sds <- sapply(numeric_data, sd, na.rm = TRUE)
  print("Standard deviations for numeric columns:")
  print(sds)
}