# R Script to load a CSV file and print summary statistics

# Prompt user for CSV file path or use command line argument
args <- commandArgs(trailingOnly = TRUE)

if (length(args) >= 1) {
  csv_file <- args[1]
} else {
  csv_file <- readline(prompt = "Enter the path to your CSV file: ")
}

# Check if file exists
if (!file.exists(csv_file)) {
  stop(paste("Error: File", csv_file, "does not exist."))
}

# Load the CSV file
data <- read.csv(csv_file, stringsAsFactors = FALSE)

# Print basic information
cat("\n=== Dataset Summary ===\n")
cat(paste("File:", csv_file, "\n"))
cat(paste("Number of rows:", nrow(data), "\n"))
cat(paste("Number of columns:", ncol(data), "\n"))
cat(paste("Column names:", paste(names(data), collapse = ", "), "\n"))

# Print summary statistics
cat("\n=== Summary Statistics ===\n")
print(summary(data))

# Print structure of the data
cat("\n=== Data Structure ===\n")
str(data)

# Print first few rows
cat("\n=== First 6 Rows ===\n")
print(head(data))

# Print basic statistics for numeric columns only
numeric_cols <- sapply(data, is.numeric)
if (any(numeric_cols)) {
  cat("\n=== Numeric Column Statistics ===\n")
  numeric_data <- data[, numeric_cols, drop = FALSE]
  
  stats_summary <- data.frame(
    Mean = sapply(numeric_data, mean, na.rm = TRUE),
    Median = sapply(numeric_data, median, na.rm = TRUE),
    SD = sapply(numeric_data, sd, na.rm = TRUE),
    Min = sapply(numeric_data, min, na.rm = TRUE),
    Max = sapply(numeric_data, max, na.rm = TRUE),
    Count = sapply(numeric_data, function(x) sum(!is.na(x)))
  )
  print(round(stats_summary, 2))
}

cat("\nAnalysis complete!\n")
