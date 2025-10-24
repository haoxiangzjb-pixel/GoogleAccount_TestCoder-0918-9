import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.jpg"

def main():
    # Load an image (using a placeholder - you'll need to specify your image path)
    # If you don't have an image, we'll create a simple test image
    try:
        # Replace 'input_image.jpg' with your actual image path
        image = cv2.imread('input_image.jpg')
        
        # If image is not found, create a test image
        if image is None:
            print("Input image not found. Creating a test image...")
            image = np.zeros((300, 300, 3), dtype=np.uint8)
            # Draw some shapes to make it visible
            cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)
            cv2.putText(image, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
        # Display the image (skip in headless environments)
        try:
            cv2.imshow('Image', image)
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the window
        except cv2.error:
            print("Could not display image (headless environment), but will save it anyway")
        
        # Generate a random filename and save the image
        random_filename = generate_random_filename()
        success = cv2.imwrite(random_filename, image)
        
        if success:
            print(f"Image saved as: {random_filename}")
        else:
            print("Failed to save the image")
            
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    main()