#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and demonstrates how to work with REST APIs in Python.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api(url):
    """Call a REST API and return the response."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()  # Return the JSON response
    except requests.exceptions.RequestException as e:
        print(f"Error calling API: {e}")
        return None

def save_script_to_random_file():
    """Create and save the API call script to a randomly named .py file."""
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # The script content that will be saved to the random file
    script_content = '''#!/usr/bin/env python3
"""
REST API Caller Script
Generated with random filename
"""

import requests
import json

def call_api_and_display_results():
    # Example API call to JSONPlaceholder (a free testing API)
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()
        
        data = response.json()
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        # Save the response to a file
        with open("api_response.json", "w") as f:
            json.dump(data, f, indent=2)
        print("\\nResponse saved to api_response.json")
        
    except requests.exceptions.RequestException as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    call_api_and_display_results()
'''
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Creating a Python script that calls a REST API...")
    
    # Generate and save the script to a random filename
    filename = save_script_to_random_file()
    
    # Demonstrate an API call with the current script
    print("\\nDemonstrating an API call to JSONPlaceholder API:")
    api_data = call_rest_api("https://jsonplaceholder.typicode.com/posts/1")
    
    if api_data:
        print(json.dumps(api_data, indent=2))
    
    print(f"\\nThe script has been saved to a randomly named file: {filename}")