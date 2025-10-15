# Load a CSV file and print summary statistics
#
# This script reads a CSV file specified by the user and prints out
# basic summary statistics for each column using the base R `summary()` function.
# It includes basic error handling for file loading.

# --- Configuration ---
# Define the path to your CSV file here.
# For demonstration, we'll assume the file is named 'data.csv'.
# Update this path as needed.
csv_file_path <- "data.csv"

# --- Main Script ---
# Check if the file exists before attempting to read it.
if (!file.exists(csv_file_path)) {
  stop("Error: The file '", csv_file_path, "' does not exist in the current working directory.")
}

# Load the CSV file into a data frame.
# The `stringsAsFactors = FALSE` argument prevents character columns from being converted to factors.
data <- read.csv(csv_file_path, stringsAsFactors = FALSE, check.names = FALSE)

# Print the first few rows of the data frame to verify it loaded correctly.
cat("First 6 rows of the loaded data:\n")
print(head(data))

# Print summary statistics for the data frame.
cat("\nSummary statistics for the data:\n")
print(summary(data))

cat("\nScript execution completed successfully.\n")