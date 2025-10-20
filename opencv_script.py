import cv2
import numpy as np
import random
import string
import os

def load_display_save_image(image_path=None):
    """
    Load an image, display it, and save this script with a random name.
    If no image is provided, creates a simple test image.
    """
    # If no image path is provided, create a test image
    if image_path is None or not os.path.exists(image_path):
        print("No image provided or found. Creating a test image...")
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        # Draw some shapes to make it visible
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)
        cv2.putText(img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    else:
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}")
            return
    
    # Check for headless environment before trying to display
    import os
    if os.environ.get('DISPLAY'):
        # We're in a GUI environment, try to display the image
        try:
            cv2.imshow('Image', img)
            print("Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
            gui_available = True
        except cv2.error as e:
            print(f"Could not display image in this environment: {e}")
            print("Skipping image display")
            gui_available = False
    else:
        print("Running in headless environment, skipping image display")
        gui_available = False
    
    # Generate a random filename for this script
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    new_filename = f"{random_name}.py"
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the content to the new file with random name
    with open(new_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {new_filename}")

if __name__ == "__main__":
    # You can specify an image path here, or leave as None to use a test image
    load_display_save_image()  # Change to load_display_save_image('/path/to/your/image.jpg') for a specific image