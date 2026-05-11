# R Script to load CSV and print summary statistics

# Prompt user for CSV file path
csv_file <- file.choose()

# Load the CSV file
data <- read.csv(csv_file)

# Print summary statistics
cat("\n=== Dataset Summary ===\n")
cat("Dimensions:", nrow(data), "rows,", ncol(data), "columns\n\n")

cat("=== Column Names ===\n")
print(names(data))

cat("\n=== Summary Statistics ===\n")
print(summary(data))

cat("\n=== Data Structure ===\n")
str(data)

cat("\n=== First Few Rows ===\n")
print(head(data))

cat("\n=== Missing Values per Column ===\n")
print(colSums(is.na(data)))

cat("\n=== Numeric Column Statistics ===\n")
numeric_cols <- sapply(data, is.numeric)
if (any(numeric_cols)) {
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
