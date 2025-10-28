import requests
import json

def call_api_and_save():
    """
    Calls a REST API and processes the response
    """
    # Example API - JSONPlaceholder (a fake REST API for testing)
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API request
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            # Parse the JSON response
            data = response.json()
            
            # Print the response data
            print("API Response:")
            print(json.dumps(data, indent=2))
            
            # Save the response to a file
            with open("api_response.json", "w") as f:
                json.dump(data, f, indent=2)
            
            print("\nResponse saved to api_response.json")
        else:
            print(f"Error: Received status code {response.status_code}")
            
    except requests.exceptions.RequestException as e:
        print(f"Error making request: {e}")
    except json.JSONDecodeError as e:
        print(f"Error decoding JSON: {e}")

if __name__ == "__main__":
    call_api_and_save()