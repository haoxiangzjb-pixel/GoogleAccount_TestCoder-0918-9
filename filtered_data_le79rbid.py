# Filtered DataFrame
import pandas as pd

# Data filtered where Age > 29
filtered_data = {'Name': ['Bob', 'Charlie', 'Eve'], 'Age': [30, 35, 32], 'City': ['London', 'Paris', 'Sydney'], 'Salary': [60000, 70000, 65000]}
df = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df)
