import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Генерация случайных данных
np.random.seed(42)  # Для воспроизводимости
n = 100
x = np.random.randn(n)
y = np.random.randn(n)

# Создание случайного имени файла
random_name = "scatter_plot_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".png"

# Создание диаграммы рассеяния
plt.figure(figsize=(8, 6))
plt.scatter(x, y, c='blue', alpha=0.6)
plt.title('Scatter Plot')
plt.xlabel('X values')
plt.ylabel('Y values')
plt.grid(True, linestyle='--', alpha=0.6)

# Сохранение диаграммы в файл
plt.savefig(random_name)
plt.close()

print(f"Scatter plot saved to: {random_name}")