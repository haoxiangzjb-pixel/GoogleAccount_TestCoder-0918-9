import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def load_and_save_image(image_path="sample_image.jpg"):
    """
    Load an image (or create a sample one) and save this script with a random name.
    
    Args:
        image_path (str): Path to the image to load
    """
    # Try to load the image
    image = cv2.imread(image_path)
    
    # If no image exists at the specified path, create a sample image
    if image is None:
        print(f"Image not found at {image_path}. Creating a sample image instead.")
        # Create a sample image (blue background with a red rectangle)
        image = np.zeros((400, 600, 3), dtype=np.uint8)
        image[:] = [255, 0, 0]  # Blue background
        cv2.rectangle(image, (100, 100), (300, 300), (0, 0, 255), -1)  # Red rectangle
        cv2.putText(image, 'Sample Image', (150, 200), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        print("Sample image created.")
    else:
        print(f"Image loaded successfully from {image_path}")
    
    # Skip displaying in headless environment
    print("Skipping image display (running in headless environment)")
    
    # Define the content to save (without recursion issues)
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def load_and_save_image(image_path="sample_image.jpg"):
    """
    Load an image (or create a sample one) and save this script with a random name.
    
    Args:
        image_path (str): Path to the image to load
    """
    # Try to load the image
    image = cv2.imread(image_path)
    
    # If no image exists at the specified path, create a sample image
    if image is None:
        print(f"Image not found at {image_path}. Creating a sample image instead.")
        # Create a sample image (blue background with a red rectangle)
        image = np.zeros((400, 600, 3), dtype=np.uint8)
        image[:] = [255, 0, 0]  # Blue background
        cv2.rectangle(image, (100, 100), (300, 300), (0, 0, 255), -1)  # Red rectangle
        cv2.putText(image, 'Sample Image', (150, 200), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        print("Sample image created.")
    else:
        print(f"Image loaded successfully from {image_path}")
    
    # Skip displaying in headless environment
    print("Skipping image display (running in headless environment)")
    
    # Define the content to save (without recursion issues)
    script_content = {!r}
    
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"This script has been saved as: {{random_filename}}")

if __name__ == "__main__":
    load_and_save_image()

'''.format("SCRIPT_PLACEHOLDER")
    
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content.replace("SCRIPT_PLACEHOLDER", script_content))
    
    print(f"This script has been saved as: {random_filename}")

if __name__ == "__main__":
    load_and_save_image()