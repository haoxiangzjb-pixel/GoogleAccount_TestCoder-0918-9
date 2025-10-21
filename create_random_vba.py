import random
import string
import os
import shutil

def generate_random_filename():
    """Generate a random filename with .vba extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.vba"

def main():
    # Read the original VBA macro
    with open('/workspace/format_excel_macro.vba', 'r') as original_file:
        vba_content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    random_filepath = f'/workspace/{random_filename}'
    
    # Write the content to the new randomly named file
    with open(random_filepath, 'w') as random_file:
        random_file.write(vba_content)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")
    print("Content of the VBA macro:")
    print(vba_content)

if __name__ == "__main__":
    main()