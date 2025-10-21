import os
import random
import string
import shutil

# Read the original VBA macro
with open('/workspace/format_excel_macro.vba', 'r') as f:
    vba_content = f.read()

# Generate a random filename with .vba extension
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.vba'
random_vba_path = f'/workspace/{random_name}'

# Write the content to the new randomly named file
with open(random_vba_path, 'w') as f:
    f.write(vba_content)

print(f"VBA macro saved to: {random_vba_path}")
print("Content:")
print(vba_content)