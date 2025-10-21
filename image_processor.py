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

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save a copy of this script
    with a random filename.
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Loaded image with shape: {image.shape}")
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    
    print("Press any key to close the image window and continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close all OpenCV windows
    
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
    
    # Load and display the image
    load_and_display_image(test_image_path)