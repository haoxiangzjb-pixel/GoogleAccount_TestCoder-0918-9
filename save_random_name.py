import os
import random
import string

def save_script_with_random_name():
    """
    Reads the API script and saves it to a randomly named .py file
    """
    # Read the content of the API script
    with open('/workspace/api_script.py', 'r') as f:
        script_content = f.read()
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    random_path = f'/workspace/{random_name}'
    
    # Write the content to the randomly named file
    with open(random_path, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_path}")
    return random_path

if __name__ == "__main__":
    save_script_with_random_name()