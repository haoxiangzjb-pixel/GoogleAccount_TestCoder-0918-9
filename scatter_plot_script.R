# R script to create a scatter plot and save it with a random filename

# Generate some sample data
set.seed(123)  # For reproducible random results
x <- rnorm(100)  # 100 random x values from normal distribution
y <- 2 * x + rnorm(100, sd = 0.5)  # y values correlated with x

# Create a scatter plot
plot_title <- "Scatter Plot"
plot(x, y, 
     main = plot_title,
     xlab = "X Values",
     ylab = "Y Values",
     pch = 19,  # Solid circles
     col = "blue",
     cex = 0.8)  # Size of points

# Add a regression line
abline(lm(y ~ x), col = "red", lwd = 2)

# Generate a random filename for saving the plot
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Save the plot as a PNG file
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = plot_title,
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,
     col = "blue",
     cex = 0.8)
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

cat("Scatter plot saved as:", random_name, "\n")