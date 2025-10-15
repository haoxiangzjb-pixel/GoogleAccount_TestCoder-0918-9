import pandas as pd
import random
import string

def create_sample_dataframe():
    """Create a sample DataFrame for demonstration."""
    data = {
        'name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
        'age': [25, 30, 35, 28, 32, 27],
        'city': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'salary': [50000, 60000, 70000, 55000, 65000, 58000]
    }
    df = pd.DataFrame(data)
    return df

def filter_dataframe(df):
    """Filter the DataFrame based on some criteria."""
    # Filter for people older than 28 and salary greater than 55000
    filtered_df = df[(df['age'] > 28) & (df['salary'] > 55000)]
    return filtered_df

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def save_filtered_dataframe_to_file():
    """Main function to create, filter, and save DataFrame to a random .py file."""
    # Create the original DataFrame
    original_df = create_sample_dataframe()
    print("Original DataFrame:")
    print(original_df)
    print("\n")
    
    # Filter the DataFrame
    filtered_df = filter_dataframe(original_df)
    print("Filtered DataFrame (age > 28 and salary > 55000):")
    print(filtered_df)
    print("\n")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving filtered DataFrame to: {random_filename}")
    
    # Save the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as file:
        file.write("# Filtered DataFrame saved to this file\n\n")
        file.write("import pandas as pd\n\n")
        file.write("# Data for the filtered DataFrame\n")
        file.write(f"filtered_data = {filtered_df.to_dict('records')}\n\n")
        file.write("# Convert to DataFrame\n")
        file.write("filtered_df = pd.DataFrame(filtered_data)\n\n")
        file.write("print('Filtered DataFrame:')\n")
        file.write("print(filtered_df)\n")
    
    print(f"Successfully saved the filtered DataFrame to {random_filename}")

if __name__ == "__main__":
    save_filtered_dataframe_to_file()