# Скрипт R для создания диаграммы рассеяния и сохранения в файл

# Генерация случайных данных
set.seed(123)  # Для воспроизводимости
x <- rnorm(100)
y <- rnorm(100)

# Создание диаграммы рассеяния
plot(x, y, main="Диаграмма рассеяния", xlab="X", ylab="Y", pch=19, col="blue")

# Сохранение диаграммы в файл PNG
png("scatter_plot_output.png")
plot(x, y, main="Диаграмма рассеяния", xlab="X", ylab="Y", pch=19, col="blue")
dev.off()

cat("Диаграмма рассеяния сохранена в файл scatter_plot_output.png\n")