#!/usr/bin/env python3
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
