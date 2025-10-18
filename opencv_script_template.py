import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename(ext='.py'):
    """Generate a random filename with the specified extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"script_{timestamp}_{random_string}{ext}"

def load_and_display_image(image_path):
    """Load and display an image using OpenCV"""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return False
    
    # Display the image in a window
    cv2.imshow('Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    return True

def main():
    # For demonstration purposes, we'll create a simple image if no image is provided
    test_image_path = "test_image.jpg"
    
    # Create a simple test image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a simple colored image
        height, width = 300, 400
        img = np.zeros((height, width, 3), dtype=np.uint8)
        
        # Add some color patterns
        img[:150, :200] = [255, 0, 0]    # Blue rectangle
        img[:150, 200:] = [0, 255, 0]    # Green rectangle
        img[150:, :200] = [0, 0, 255]    # Red rectangle
        img[150:, 200:] = [255, 255, 0]  # Cyan rectangle
        
        cv2.imwrite(test_image_path, img)
        print(f"Created test image: {test_image_path}")
    
    # Load and display the image
    success = load_and_display_image(test_image_path)
    
    if success:
        print("Image loaded and displayed successfully!")
        
        # Generate a random Python filename
        random_py_filename = generate_random_filename('.py')
        
        # Read this script's content
        with open(__file__, 'r') as f:
            script_content = f.read()
        
        # Write the script content to the new random filename
        with open(random_py_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script saved to randomly named file: {random_py_filename}")
    else:
        print("Failed to load image.")

if __name__ == "__main__":
    main()