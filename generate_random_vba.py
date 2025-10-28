import random
import string
import os
import shutil

def generate_random_filename(ext=".vba"):
    """Generate a random filename with the specified extension."""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_string + ext

def copy_vba_with_random_name():
    # Source file
    source_file = "format_excel_macro.bas"
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Copy the file with the random name
    shutil.copy(source_file, random_filename)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    random_file = copy_vba_with_random_name()