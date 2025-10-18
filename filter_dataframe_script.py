import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 52000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n" + "="*50 + "\n")

# Filter the DataFrame: People with age less than 30
filtered_df = df[df['Age'] < 30]

print("Filtered DataFrame (Age < 30):")
print(filtered_df)
print("\n" + "="*50 + "\n")

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Save the filtered DataFrame to the randomly named .py file
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n\n")
    f.write("import pandas as pd\n\n")
    f.write("filtered_data = " + str(filtered_df.to_dict()) + "\n\n")
    f.write("df = pd.DataFrame(filtered_data)\n\n")
    f.write("print('Filtered DataFrame:')\n")
    f.write("print(df)\n")

print(f"Filtered DataFrame saved to: {random_filename}")

# Show the content of the created file
print("\n" + "="*50 + "\n")
print(f"Content of {random_filename}:")
with open(random_filename, 'r') as f:
    print(f.read())