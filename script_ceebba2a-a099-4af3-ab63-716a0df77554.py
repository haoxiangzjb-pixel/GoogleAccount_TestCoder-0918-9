#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script will fetch data from a public API and display the results.
"""

import requests
import json
import uuid

def fetch_api_data():
    """
    Function to fetch data from a REST API
    """
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")
        return None

def save_script_with_random_name():
    """
    Function to save this script with a random name
    """
    # Get the content of this script
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Generate a random filename
    random_filename = f"script_{str(uuid.uuid4())}.py"
    
    # Save the script with the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Fetching data from REST API...")
    api_data = fetch_api_data()
    
    print("\nSaving this script with a random name...")
    random_file = save_script_with_random_name()
    
    print(f"\nCompleted! API data retrieved and script saved as {random_file}")