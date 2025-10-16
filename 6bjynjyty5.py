#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API
"""
import requests
import json

def call_rest_api(url):
    """
    Calls a REST API and prints the response
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        print(f"Status Code: {response.status_code}")
        print(f"Response Headers: {dict(response.headers)}")
        print(f"Response Body: {json.dumps(response.json(), indent=2)}")
        
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while making the request: {e}")
        return None
    except json.JSONDecodeError as e:
        print(f"Error occurred while parsing JSON response: {e}")
        print(f"Response text: {response.text}")
        return None

if __name__ == "__main__":
    # Using a public API for demonstration
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    print(f"Calling API: {api_url}")
    result = call_rest_api(api_url)