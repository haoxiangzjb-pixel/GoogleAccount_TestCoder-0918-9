# R script to create a scatter plot and save it with a random filename

# Generate random data for the scatter plot
set.seed(123)  # For reproducible results
x <- rnorm(50)  # 50 random x values from normal distribution
y <- 2 * x + rnorm(50, sd = 0.5)  # y values with some correlation to x

# Create a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
png(filename = random_name, width = 800, height = 600)  # Create PNG device
plot(x, y, 
     main = "Scatter Plot Example", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = "blue",
     cex = 1.2)  # size of points

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Close the PNG device (this saves the file)
dev.off()

# Print the name of the saved file
cat("Scatter plot saved as:", random_name, "\n")