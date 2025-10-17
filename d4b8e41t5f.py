import requests
import random
import string
import os

def call_rest_api():
    """
    Function to call a REST API and return the response
    """
    # Example API - JSONPlaceholder (a fake REST API for testing)
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Print the response data
        print("API Response Status Code:", response.status_code)
        print("API Response Data:", response.json())
        
        return response.json()
    
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_script_to_random_file():
    """
    Save this script to a randomly named .py file
    """
    # Get the current script content by reading this file
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving this script to: {random_filename}")
    
    # Save the script to the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved successfully to {random_filename}")

# Main execution
if __name__ == "__main__":
    # Call the API
    api_data = call_rest_api()
    
    # Save this script to a randomly named file
    save_script_to_random_file()