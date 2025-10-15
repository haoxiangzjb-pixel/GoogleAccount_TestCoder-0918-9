#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script will fetch data from a public API and display the results.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api():
    """
    Call a REST API and return the response.
    Using JSONPlaceholder API as an example public API.
    """
    try:
        # Using JSONPlaceholder, a free online REST API for testing
        api_url = "https://jsonplaceholder.typicode.com/posts/1"
        
        print(f"Making GET request to: {api_url}")
        
        # Make the API call
        response = requests.get(api_url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print("API call successful!")
        print(f"Response data: {json.dumps(data, indent=2)}")
        
        return data
        
    except requests.exceptions.HTTPError as http_err:
        print(f"HTTP error occurred: {http_err}")
    except requests.exceptions.ConnectionError as conn_err:
        print(f"Connection error occurred: {conn_err}")
    except requests.exceptions.Timeout as timeout_err:
        print(f"Timeout error occurred: {timeout_err}")
    except requests.exceptions.RequestException as req_err:
        print(f"An error occurred: {req_err}")
    
    return None

def save_to_random_file(content):
    """Save content to a randomly named .py file."""
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as file:
        file.write(content)
    
    print(f"Content saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Starting REST API call script...")
    
    # Call the API
    api_data = call_rest_api()
    
    if api_data:
        # Create content to save
        content_to_save = f'''#!/usr/bin/env python3
# Randomly generated file containing API response data
# Generated on: {__import__('datetime').datetime.now()}

API_RESPONSE_DATA = {json.dumps(api_data, indent=2)}

def display_api_data():
    print("API Response Data:")
    for key, value in API_RESPONSE_DATA.items():
        print(f"{{key}}: {{value}}")

if __name__ == "__main__":
    display_api_data()
'''
        
        # Save the API response to a randomly named .py file
        random_file = save_to_random_file(content_to_save)
        print(f"Successfully created file: {random_file}")
    else:
        print("Failed to retrieve data from the API.")