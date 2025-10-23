import pandas as pd
import random
import string
import os

def filter_and_save_dataframe():
    """
    Creates a sample DataFrame, filters it, and saves the filtered data
    to a randomly named .py file.
    """
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 32, 27, 31, 29],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 58000, 62000, 57000]
    }

    df = pd.DataFrame(data)

    # Filter the DataFrame: people older than 28
    filtered_df = df[df['Age'] > 28]

    print("Original DataFrame:")
    print(df)
    print(f"\nShape of original DataFrame: {df.shape}")
    
    print("\nFiltered DataFrame (Age > 28):")
    print(filtered_df)
    print(f"Shape of filtered DataFrame: {filtered_df.shape}")

    # Generate a random filename with a more descriptive prefix
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f'filtered_result_{random_suffix}.py'

    # Save the filtered DataFrame to the randomly named file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame saved to file\n")
        f.write("import pandas as pd\n\n")
        
        # Write the filtered data as a dictionary
        f.write("filtered_data = ")
        f.write(filtered_df.to_json(orient='records', indent=2))
        f.write("\n\n# Convert back to DataFrame if needed\n")
        f.write("df_filtered = pd.DataFrame(filtered_data)\n")
        f.write("print('Filtered DataFrame loaded from file:')\n")
        f.write("print(df_filtered)\n")
        f.write("print(f'Shape: {df_filtered.shape}')\n")

    print(f"\nFiltered data successfully saved to: {random_filename}")
    print(f"File size: {os.path.getsize(random_filename)} bytes")
    
    return random_filename

if __name__ == "__main__":
    # Run the function
    generated_file = filter_and_save_dataframe()
    
    print(f"\nTo run the generated script, use: python {generated_file}")