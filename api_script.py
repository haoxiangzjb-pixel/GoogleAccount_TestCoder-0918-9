#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script demonstrates making a GET request to a public API and handling the response.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api():
    """
    Call a REST API and return the response.
    Using JSONPlaceholder API as an example of a public testing API.
    """
    try:
        # Using JSONPlaceholder, a free online REST API for testing
        url = "https://jsonplaceholder.typicode.com/posts/1"
        print(f"Making GET request to: {url}")
        
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("Request successful!")
            print(f"Status code: {response.status_code}")
            
            # Return the JSON response
            return response.json()
        else:
            print(f"Request failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the request: {e}")
        return None

def save_script_to_random_file():
    """Save this script to a randomly named .py file."""
    random_filename = generate_random_filename()
    
    # The content of this script
    script_content = '''#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script demonstrates making a GET request to a public API and handling the response.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api():
    """
    Call a REST API and return the response.
    Using JSONPlaceholder API as an example of a public testing API.
    """
    try:
        # Using JSONPlaceholder, a free online REST API for testing
        url = "https://jsonplaceholder.typicode.com/posts/1"
        print(f"Making GET request to: {url}")
        
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("Request successful!")
            print(f"Status code: {response.status_code}")
            
            # Return the JSON response
            return response.json()
        else:
            print(f"Request failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the request: {e}")
        return None

def main():
    """Main function to execute the API call and display results."""
    print("Starting REST API call script...")
    
    # Call the API
    data = call_rest_api()
    
    if data:
        print("\\nAPI Response:")
        print(json.dumps(data, indent=2))
    else:
        print("Failed to retrieve data from the API.")

if __name__ == "__main__":
    main()
'''
    
    try:
        with open(random_filename, 'w') as file:
            file.write(script_content)
        print(f"Script saved to: {random_filename}")
        return random_filename
    except Exception as e:
        print(f"Error saving script: {e}")
        return None

def main():
    """Main function to execute the API call and display results."""
    print("Starting REST API call script...")
    
    # Call the API
    data = call_rest_api()
    
    if data:
        print("\nAPI Response:")
        print(json.dumps(data, indent=2))
    else:
        print("Failed to retrieve data from the API.")
    
    # Save this script to a randomly named file
    print("\nSaving this script to a randomly named file...")
    saved_filename = save_script_to_random_file()
    
    if saved_filename:
        print(f"Successfully saved script as: {saved_filename}")
    else:
        print("Failed to save the script to a random filename.")

if __name__ == "__main__":
    main()