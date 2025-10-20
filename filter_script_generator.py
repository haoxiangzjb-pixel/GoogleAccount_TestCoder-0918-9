import pandas as pd
import random
import string

def create_and_filter_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
        'Age': [25, 30, 35, 28, 32, 27],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    print("\n")
    
    # Filter the DataFrame (e.g., people older than 28)
    filtered_df = df[df['Age'] > 28]
    print("Filtered DataFrame (Age > 28):")
    print(filtered_df)
    print("\n")
    
    # Generate a random filename
    random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
    
    # Create content for the new .py file
    file_content = f'''# This file was generated with filtered data
import pandas as pd

# Filtered DataFrame (Age > 28)
filtered_data = {filtered_df.to_dict()}

# Convert back to DataFrame
df_from_file = pd.DataFrame(filtered_data)
print("Filtered DataFrame loaded from generated file:")
print(df_from_file)
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(file_content)
    
    print(f"Filtered DataFrame saved to: {random_filename}")
    
    return random_filename

if __name__ == "__main__":
    created_file = create_and_filter_dataframe()
    print(f"Successfully created file: {created_file}")