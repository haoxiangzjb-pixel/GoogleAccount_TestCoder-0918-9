#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and save the response to a file.
"""
import requests
import json
import random
import string

def call_rest_api():
    # Example API - JSONPlaceholder (a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API request
        response = requests.get(api_url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        # Generate a random filename
        random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.py'
        
        # Save the response data to the randomly named file
        with open(random_filename, 'w') as file:
            file.write("# API Response Data\n")
            file.write(f"# Retrieved from: {api_url}\n")
            file.write("api_response = ")
            file.write(json.dumps(data, indent=2))
        
        print(f"API response saved to: {random_filename}")
        return random_filename
        
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")
        return None
    except Exception as e:
        print(f"An unexpected error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()