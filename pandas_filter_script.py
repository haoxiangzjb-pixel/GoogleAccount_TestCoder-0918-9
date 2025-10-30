import pandas as pd
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def filter_and_save_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 32, 27, 31, 29],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
    }
    
    df = pd.DataFrame(data)
    
    # Filter the DataFrame: people older than 28
    filtered_df = df[df['Age'] > 28]
    
    print("Original DataFrame:")
    print(df)
    print("\nFiltered DataFrame (Age > 28):")
    print(filtered_df)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame saved to this file\n\n")
        f.write("import pandas as pd\n\n")
        f.write("# Data for the filtered DataFrame\n")
        f.write(f"filtered_data = {filtered_df.to_dict('records')}\n\n")
        f.write("# Create DataFrame from the saved data\n")
        f.write("df = pd.DataFrame(filtered_data)\n\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(df)\n")
    
    print(f"\nFiltered DataFrame saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    filter_and_save_dataframe()