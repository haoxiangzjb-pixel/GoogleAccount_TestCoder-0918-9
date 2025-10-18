import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def save_script_with_random_name():
    """Save the API call script with a random name."""
    # Read the content of the original API script
    with open('/workspace/api_call_script.py', 'r') as original_file:
        script_content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the content to the new file with random name
    with open(f'/workspace/{random_filename}', 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved with random filename: {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_script_with_random_name()