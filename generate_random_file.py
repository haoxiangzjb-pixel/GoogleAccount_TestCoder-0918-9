import os
import random
import string
import shutil

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
random_filename = f"{random_name}.py"

# Source file
source_file = "/workspace/flask_app.py"
destination_file = f"/workspace/{random_filename}"

# Copy the Flask app to the randomly named file
shutil.copy2(source_file, destination_file)

print(f"Flask app copied to: {destination_file}")
print(f"Random filename: {random_filename}")