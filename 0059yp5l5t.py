# Filtered DataFrame saved to this file

import pandas as pd

# Data for the filtered DataFrame
filtered_data = [{'name': 'Bob', 'age': 30, 'city': 'London', 'salary': 60000}, {'name': 'Charlie', 'age': 35, 'city': 'Paris', 'salary': 70000}, {'name': 'Eve', 'age': 32, 'city': 'Sydney', 'salary': 65000}]

# Convert to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print('Filtered DataFrame:')
print(filtered_df)
