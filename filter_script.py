import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 22, 33],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 65000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)

# Filter the DataFrame (for example, people with age > 28)
filtered_df = df[df['Age'] > 28]

print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create content for the new Python file
file_content = f'''# This file was generated with filtered data
import pandas as pd

# Filtered DataFrame saved as a dictionary
filtered_data = {filtered_df.to_dict(orient='records')}

# Convert back to DataFrame
df_filtered = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from generated file:")
print(df_filtered)
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(file_content)

print(f"\nFiltered data saved to: {random_filename}")
print(f"File exists: {os.path.exists(random_filename)}")