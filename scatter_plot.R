# Скрипт R для построения диаграммы рассеяния

# Генерация случайного имени файла
set.seed(42)  # Для воспроизводимости
random_name <- paste0("scatter_plot_", sample(1:10000, 1), ".png")

# Создание данных
x <- runif(100, min = 0, max = 10)
y <- 2 * x + rnorm(100, mean = 0, sd = 3)

# Создание диаграммы рассеяния
png(filename = random_name, width = 800, height = 600)
plot(x, y,
     main = "Диаграмма рассеяния",
     xlab = "X значение",
     ylab = "Y значение",
     pch = 19,
     col = "blue",
     cex = 1.5)
abline(lm(y ~ x), col = "red", lwd = 2)
legend("topleft", legend = c("Точки", "Линия регрессии"), col = c("blue", "red"), pch = c(19, NA), lty = c(NA, 1))
dev.off()

cat("Диаграмма сохранена в файл:", random_name, "\n")
