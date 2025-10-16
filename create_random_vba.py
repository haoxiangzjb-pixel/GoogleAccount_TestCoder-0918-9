import os
import random
import string
import shutil

def generate_random_filename(extension=".vba"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def main():
    # Source macro file
    source_file = "format_excel_macro.bas"
    
    # Generate a random filename with .vba extension
    random_filename = generate_random_filename(".vba")
    
    # Copy the macro file with the random name
    shutil.copy(source_file, random_filename)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    main()