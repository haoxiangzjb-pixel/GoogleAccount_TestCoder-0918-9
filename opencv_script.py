import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image from file
    image_path = 'test_image.png'
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Check if we're in a headless environment by checking for display
    import os
    display = os.getenv('DISPLAY')
    if not display:
        print("Running in headless environment - skipping image display")
    else:
        # Display the image in a window
        cv2.imshow('Loaded Image', image)
        
        # Wait for a key press (0 means wait indefinitely)
        print("Press any key to close the image window...")
        cv2.waitKey(0)
        
        # Close all OpenCV windows
        cv2.destroyAllWindows()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the script with a random name
    script_content = '''# OpenCV Image Processing Script
import cv2
import numpy as np

def main():
    # Load an image from file
    image_path = 'test_image.png'
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Check if we're in a headless environment by checking for display
    import os
    display = os.getenv('DISPLAY')
    if not display:
        print("Running in headless environment - skipping image display")
    else:
        # Display the image in a window
        cv2.imshow('Loaded Image', image)
        
        # Wait for a key press (0 means wait indefinitely)
        print("Press any key to close the image window...")
        cv2.waitKey(0)
        
        # Close all OpenCV windows
        cv2.destroyAllWindows()

if __name__ == "__main__":
    main()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random filename: {random_filename}")

if __name__ == "__main__":
    main()