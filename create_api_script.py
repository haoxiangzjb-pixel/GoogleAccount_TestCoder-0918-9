#!/usr/bin/env python3
"""
Script that creates another Python script using Requests to call a REST API
and saves that new script with a random filename.
"""

import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Content of the API script to be saved
api_script_content = '''#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script was randomly generated.
"""

import requests
import json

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
    print("Calling REST API...")
    data = call_rest_api()
    
    if data:
        print("API Response received:")
        print(json.dumps(data, indent=2))
    else:
        print("Failed to retrieve data from API")

if __name__ == "__main__":
    main()
'''

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Creating API script with random name: {random_filename}")
    
    # Write the API script content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(api_script_content)
    
    print(f"Successfully created API script: {random_filename}")

if __name__ == "__main__":
    main()