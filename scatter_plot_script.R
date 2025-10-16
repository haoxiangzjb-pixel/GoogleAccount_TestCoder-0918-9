# Генерация случайных данных
set.seed(123)  # Для воспроизводимости
n <- 100
x <- rnorm(n)
y <- rnorm(n)

# Создание случайного имени файла
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Создание диаграммы рассеяния
png(random_name, width = 800, height = 600)
plot(x, y, main = "Scatter Plot", xlab = "X values", ylab = "Y values", pch = 19, col = "blue")
dev.off()

cat("Scatter plot saved to:", random_name, "\n")