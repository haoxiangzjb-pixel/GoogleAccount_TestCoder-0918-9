import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{timestamp}_{random_string}{extension}"

def load_and_process_image(image_path):
    """
    Load an image using OpenCV and save a copy of this script
    with a random filename.
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Loaded image with shape: {image.shape}")
    
    # Since we might be in a headless environment, we'll skip the display
    # but still simulate the functionality
    print(f"Image loaded successfully. Dimensions: {image.shape[1]}x{image.shape[0]} pixels")
    print(f"Color channels: {image.shape[2]}")
    
    # Read the current script content
    current_script_path = __file__
    with open(current_script_path, 'r') as f:
        script_content = f.read()
    
    # Generate a random filename with .py extension
    random_filename = generate_random_filename('.py')
    
    # Save the script content to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")
    
    return random_filename

if __name__ == "__main__":
    # For demonstration purposes, we'll create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a simple colored image for testing
        sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_image[:, :100] = [255, 0, 0]      # Blue region
        sample_image[:, 100:200] = [0, 255, 0]   # Green region
        sample_image[:, 200:] = [0, 0, 255]      # Red region
        
        cv2.imwrite(test_image_path, sample_image)
        print(f"Created test image: {test_image_path}")
    
    # Load and process the image
    load_and_process_image(test_image_path)