import random
import string
import os
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    filename = f"format_macro_{random_string}.vba"
    return filename

def read_vba_template():
    """Read the VBA macro template from file"""
    with open('format_macro_template.vba', 'r') as file:
        return file.read()

def save_vba_macro():
    """Generate random filename and save the VBA macro"""
    vba_content = read_vba_template()
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    
    # Write the VBA content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(vba_content)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_vba_macro()