import pandas as pd
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def filter_and_save_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank'],
        'Age': [25, 30, 35, 28, 27, 32],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'Salary': [50000, 60000, 70000, 55000, 58000, 65000]
    }
    
    df = pd.DataFrame(data)
    
    # Filter the DataFrame: select people older than 28
    filtered_df = df[df['Age'] > 28]
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the content to save - the filtered DataFrame as Python code
    content = f"""# Filtered DataFrame saved to this file
# Filter: Age > 28
import pandas as pd

# Filtered data
data = {filtered_df.to_dict('records')}

# Create DataFrame
filtered_df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(filtered_df)
"""
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(content)
    
    print(f"Original DataFrame:")
    print(df)
    print(f"\nFiltered DataFrame (Age > 28):")
    print(filtered_df)
    print(f"\nFiltered DataFrame saved to: {random_filename}")
    
    return random_filename

if __name__ == "__main__":
    filter_and_save_dataframe()