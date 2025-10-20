# Filtered DataFrame saved to this file
import pandas as pd

# Data as a dictionary
filtered_data = [{'Name': 'Bob', 'Age': 32, 'City': 'London', 'Salary': 65000}, {'Name': 'David', 'Age': 47, 'City': 'Tokyo', 'Salary': 80000}, {'Name': 'Frank', 'Age': 38, 'City': 'Berlin', 'Salary': 72000}, {'Name': 'Henry', 'Age': 51, 'City': 'Rome', 'Salary': 90000}]

# Convert to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print('Filtered DataFrame:')
print(filtered_df)
