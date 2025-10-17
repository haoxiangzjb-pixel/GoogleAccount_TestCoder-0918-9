import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Create a sample image if no image exists
    sample_img_path = "sample_image.jpg"
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 0]  # Blue color background
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
    cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    cv2.imwrite(sample_img_path, sample_img)
    
    # Load an image (using the sample image we just created)
    image = cv2.imread(sample_img_path)
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    print("Image loaded successfully.")
    
    # NOTE: We cannot display the image in headless environment, 
    # but the functionality is included as requested
    try:
        # Display the image
        cv2.imshow('Loaded Image', image)
        print("Displaying image. Press any key in the image window to continue...")
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows()  # Close the image window
    except cv2.error as e:
        print(f"Could not display image (possibly running in headless environment): {e}")
        print("Continuing...")

if __name__ == "__main__":
    main()