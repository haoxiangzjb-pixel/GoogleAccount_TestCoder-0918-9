import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate random data
np.random.seed(42)
x = np.random.randn(100)
y = 2 * x + np.random.randn(100) * 0.5

# Create a scatter plot
plt.figure(figsize=(10, 8))
plt.scatter(x, y, alpha=0.7, color='blue')
plt.title('Scatter Plot')
plt.xlabel('X values')
plt.ylabel('Y values')

# Add a regression line
z = np.polyfit(x, y, 1)
p = np.poly1d(z)
plt.plot(x, p(x), "r--", linewidth=2)

# Generate a random filename
random_name = 'scatter_plot_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.png'

# Save the plot
plt.savefig(random_name)
plt.close()

print(f"Scatter plot saved as: {random_name}")