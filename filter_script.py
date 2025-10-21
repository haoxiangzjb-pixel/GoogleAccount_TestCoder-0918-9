import pandas as pd
import random
import string
import os

def create_and_filter_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 22, 40, 33, 27],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
    }
    
    df = pd.DataFrame(data)
    
    # Filter the DataFrame (e.g., people older than 28)
    filtered_df = df[df['Age'] > 28]
    
    return filtered_df

def generate_random_filename():
    # Generate a random filename with .py extension
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_filtered_data_to_file(filtered_df, output_filename):
    # Save the filtered DataFrame to the randomly named .py file
    with open(output_filename, 'w') as f:
        f.write("# Filtered DataFrame saved to this file\n")
        f.write("import pandas as pd\n\n")
        f.write("# The filtered DataFrame:\n")
        f.write(f"filtered_data = {filtered_df.to_dict()}\n\n")
        f.write("# Convert back to DataFrame\n")
        f.write("df = pd.DataFrame(filtered_data)\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(df)\n")

def main():
    print("Creating and filtering DataFrame...")
    filtered_df = create_and_filter_dataframe()
    
    print("Filtered DataFrame:")
    print(filtered_df)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"\nSaving filtered data to randomly named file: {random_filename}")
    
    # Save the filtered data to the randomly named file
    save_filtered_data_to_file(filtered_df, random_filename)
    
    print(f"Successfully saved filtered data to {random_filename}")

if __name__ == "__main__":
    main()