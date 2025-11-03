#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and save the response to a file.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def call_rest_api():
    """Call a REST API and return the response"""
    # Using JSONPlaceholder as a demo API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error calling API: {e}")
        return None

def main():
    # Call the API
    data = call_rest_api()
    
    if data:
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Saving API response to: {random_filename}")
        
        # Save the API response to the randomly named file
        with open(random_filename, 'w') as f:
            json.dump(data, f, indent=2)
        
        print(f"Successfully saved API response to {random_filename}")
    else:
        print("Failed to retrieve data from API")

if __name__ == "__main__":
    main()