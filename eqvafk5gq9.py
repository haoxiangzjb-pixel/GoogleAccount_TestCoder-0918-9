import cv2
import numpy as np
import os
import random
import string

def create_test_image():
    """Create a simple test image with shapes and colors"""
    # Create a blank image (white background)
    img = 255 * np.ones((400, 600, 3), dtype=np.uint8)
    
    # Draw some shapes to make the image interesting
    cv2.rectangle(img, (50, 50), (200, 150), (0, 255, 0), -1)  # Green rectangle
    cv2.circle(img, (300, 200), 75, (255, 0, 0), -1)          # Blue circle
    cv2.putText(img, 'Test Image', (200, 350), cv2.FONT_HERSHEY_SIMPLEX, 2, (0, 0, 0), 3)  # Black text
    
    return img

def main():
    # Create a test image
    test_img = create_test_image()
    
    # Save the test image to work with
    test_img_path = 'test_image.png'
    cv2.imwrite(test_img_path, test_img)
    
    # Load an image (using the test image we just created)
    image = cv2.imread(test_img_path)
    
    if image is None:
        print(f"Error: Could not load image from {test_img_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Skip displaying in GUI since there's no display available in this environment
    print("Image would be displayed in a GUI window if display is available")
    
    # Generate a random filename for saving
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.png'
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Error: Could not save image")

if __name__ == "__main__":
    main()