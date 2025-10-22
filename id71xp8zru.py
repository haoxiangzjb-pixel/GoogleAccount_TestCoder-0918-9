import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it (if GUI is available), and save this script with a random name
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Print image information
    print(f"Image shape: {img.shape}")
    print(f"Image dtype: {img.dtype}")
    
    # Try to display the image if GUI is available
    try:
        # Check if we're in a GUI environment
        import os
        display_env = os.environ.get('DISPLAY')
        if display_env:
            cv2.imshow('Loaded Image', img)
            print("Displaying image. Press any key to close the window...")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the window
        else:
            print("No display environment available, skipping image display.")
            print("Image loaded successfully but not displayed (no GUI available).")
    except cv2.error as e:
        print(f"Could not display image due to error: {e}")
        print("Image loaded successfully but not displayed.")
    
    # Generate a random filename for this script
    random_script_name = generate_random_filename(".py")
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the new file with random name
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_script_name}")

if __name__ == "__main__":
    # Example usage - you can change this path to any image you have
    # For now, I'll create a simple test image since we don't know what images are available
    test_img = np.zeros((300, 300, 3), dtype=np.uint8)
    test_img[:, :150] = [255, 0, 0]  # Blue half
    test_img[:, 150:] = [0, 255, 0]  # Green half
    
    # Save the test image
    test_image_path = "test_image.jpg"
    cv2.imwrite(test_image_path, test_img)
    
    # Load and display the test image
    load_and_display_image(test_image_path)
    
    # Clean up the test image file after use
    if os.path.exists(test_image_path):
        os.remove(test_image_path)