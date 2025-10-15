# OpenCV Image Processing Script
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
