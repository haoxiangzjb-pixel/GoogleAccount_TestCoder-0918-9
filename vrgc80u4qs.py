# Filtered DataFrame saved to this file
# Filter: Age > 28
import pandas as pd

# Filtered data
data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'Frank', 'Age': 32, 'City': 'Berlin', 'Salary': 65000}]

# Create DataFrame
filtered_df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(filtered_df)
