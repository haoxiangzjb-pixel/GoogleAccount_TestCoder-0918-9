import pandas as pd
import random
import string
import os

def create_filtered_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 22, 45, 33, 29],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
    }
    
    df = pd.DataFrame(data)
    
    # Filter the DataFrame: People older than 28 and salary greater than 55000
    filtered_df = df[(df['Age'] > 28) & (df['Salary'] > 55000)]
    
    return filtered_df

def generate_random_filename():
    # Generate a random filename with .py extension
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def save_filtered_dataframe_to_file():
    # Get the filtered DataFrame
    filtered_df = create_filtered_dataframe()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame saved as Python code\n\n")
        f.write("import pandas as pd\n\n")
        f.write("# Data for the filtered DataFrame\n")
        f.write(f"filtered_data = {filtered_df.to_dict('records')}\n\n")
        f.write("# Create DataFrame from the saved data\n")
        f.write("filtered_df = pd.DataFrame(filtered_data)\n\n")
        f.write("# Display the filtered DataFrame\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(filtered_df)\n")
    
    print(f"Filtered DataFrame saved to {random_filename}")
    print("Filtered DataFrame:")
    print(filtered_df)
    
    return random_filename

if __name__ == "__main__":
    # Make sure pandas is available
    try:
        import pandas as pd
        print("Pandas is available. Creating filtered DataFrame...")
    except ImportError:
        print("Pandas is not installed. Installing pandas...")
        import subprocess
        subprocess.check_call(["pip", "install", "pandas"])
        import pandas as pd
    
    # Save the filtered DataFrame to a randomly named .py file
    filename = save_filtered_dataframe_to_file()