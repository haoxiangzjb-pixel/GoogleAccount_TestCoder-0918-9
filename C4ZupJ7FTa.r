# R script to create a bar chart

# Create sample data
data <- data.frame(
  category = c("A", "B", "C", "D", "E"),
  values = c(23, 45, 56, 78, 32)
)

# Create bar chart
barplot(data$values,
        names.arg = data$category,
        main = "Sample Bar Chart",
        xlab = "Category",
        ylab = "Values",
        col = rainbow(length(data$category)),
        border = "black")

# Optional: Save the plot to a file
# png("bar_chart.png", width = 800, height = 600)
# barplot(data$values,
#         names.arg = data$category,
#         main = "Sample Bar Chart",
#         xlab = "Category",
#         ylab = "Values",
#         col = rainbow(length(data$category)),
#         border = "black")
# dev.off()

cat("Bar chart created successfully!\n")