#!/usr/bin/env python3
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
        print("\nResponse saved to api_response.json")
        
    except requests.exceptions.RequestException as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    call_api_and_display_results()
