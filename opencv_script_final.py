import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def main():
    # Load an image (using a placeholder - you'll need to specify an actual image path)
    # For demonstration, we'll create a simple image if no image exists
    image_path = "sample_image.jpg"  # Placeholder path
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(image_path):
        print("Sample image not found, creating a simple test image...")
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(sample_img, 'TEST', (100, 150), cv2.FONT_HERSHEY_SIMPLEX, 2, (0, 0, 0), 2)
        cv2.imwrite("sample_image.jpg", sample_img)
        image_path = "sample_image.jpg"
    
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print("Error: Could not load image.")
        return
    
    # Check if we're in a headless environment
    try:
        # Try to display the image
        cv2.imshow('Loaded Image', img)
        print("Displaying image. Press any key to continue...")
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows()  # Close the window
    except cv2.error as e:
        print(f"Could not display image (headless environment): {e}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image with the random filename but with .jpg extension
    output_path = random_filename.replace('.py', '.jpg')  # Change to image extension for actual image save
    cv2.imwrite(output_path, img)
    print(f"Image saved as: {output_path}")
    
    # Get the content of this script
    script_content = '''import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def main():
    # Load an image (using a placeholder - you'll need to specify an actual image path)
    # For demonstration, we'll create a simple image if no image exists
    image_path = "sample_image.jpg"  # Placeholder path
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(image_path):
        print("Sample image not found, creating a simple test image...")
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(sample_img, 'TEST', (100, 150), cv2.FONT_HERSHEY_SIMPLEX, 2, (0, 0, 0), 2)
        cv2.imwrite("sample_image.jpg", sample_img)
        image_path = "sample_image.jpg"
    
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print("Error: Could not load image.")
        return
    
    # Check if we're in a headless environment
    try:
        # Try to display the image
        cv2.imshow('Loaded Image', img)
        print("Displaying image. Press any key to continue...")
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows()  # Close the window
    except cv2.error as e:
        print(f"Could not display image (headless environment): {e}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image with the random filename but with .jpg extension
    output_path = random_filename.replace('.py', '.jpg')  # Change to image extension for actual image save
    cv2.imwrite(output_path, img)
    print(f"Image saved as: {output_path}")
    
    # Get the content of this script
    script_content = # This would be the content of this script
    # For this example, we'll skip saving the script again to avoid infinite recursion

if __name__ == "__main__":
    main()
'''
    
    # Write the Python script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved as: {random_filename}")

if __name__ == "__main__":
    main()