import cv2
import numpy as np
import os
import random
import string

def create_opencv_script():
    """
    Creates a Python script using OpenCV that loads, displays, and saves an image.
    The script is then saved with a random .py filename.
    """
    # Define the content of the OpenCV script
    opencv_script_content = '''import cv2
import numpy as np
import os
import random
import string

def load_display_save_image(image_path=None):
    """
    Loads an image, displays it, and saves it with a random filename.
    If no image path is provided, creates a sample image.
    """
    # If no image path provided, create a sample image
    if image_path is None or not os.path.exists(image_path):
        print("No input image provided. Creating a sample image...")
        # Create a sample image (300x300 with random colors)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        # Add some shapes to make it interesting
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.circle(img, (150, 150), 50, (0, 0, 255), -1)  # Red circle
        original_img = img
    else:
        # Load the image from the provided path
        original_img = cv2.imread(image_path)
        if original_img is None:
            print(f"Could not load image from {image_path}. Creating a sample image instead.")
            img = np.zeros((300, 300, 3), dtype=np.uint8)
            cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)
            cv2.circle(img, (150, 150), 50, (0, 0, 255), -1)
            original_img = img

    # Check for headless environment before trying to display
    if os.environ.get('DISPLAY'):
        # We're in a GUI environment, try to display the image
        try:
            cv2.imshow('Original Image', original_img)
            print("Press any key to close the image window...")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the window
        except cv2.error as e:
            print(f"Could not display image in this environment: {e}")
            print("Skipping image display")
    else:
        print("Running in headless environment, skipping image display")
    
    # Generate a random filename for the saved image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, original_img)
    
    if success:
        print(f"Image saved as: {output_filename}")
    else:
        print("Failed to save the image.")
    
    return output_filename

if __name__ == "__main__":
    # You can specify an image path here, or leave as None to use a test image
    saved_filename = load_display_save_image()  # Change to load_display_save_image('/path/to/your/image.jpg') for a specific image
    print(f"Script completed. Image saved as: {saved_filename}")
'''

    # Generate a random filename for the Python script
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    script_filename = f"{random_name}.py"
    
    # Write the OpenCV script content to the new file with random name
    with open(script_filename, 'w') as f:
        f.write(opencv_script_content)
    
    print(f"OpenCV Python script saved with random name: {script_filename}")
    return script_filename

if __name__ == "__main__":
    random_script_name = create_opencv_script()
    print(f"Created OpenCV script with random name: {random_script_name}")