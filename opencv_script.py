import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + extension

def main():
    # Try to load a sample image - you can replace this with your own image path
    # For demonstration, we'll create a simple image if no image exists
    sample_image_path = "sample_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(sample_image_path):
        # Create a simple colored image
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 50]  # Blue, Green, Red values
        # Add some shapes to make it more interesting
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.circle(img, (150, 150), 50, (0, 0, 255), 3)
        cv2.putText(img, 'Sample Image', (70, 100), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        cv2.imwrite(sample_image_path, img)
        print(f"Created sample image: {sample_image_path}")
    
    # Load the image
    image = cv2.imread(sample_image_path)
    
    if image is None:
        print(f"Error: Could not load image from {sample_image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press
    print("Press any key to close the image window and continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename for the script
    random_script_name = generate_random_filename(".py")
    
    # Save this script with the random name
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + extension

def main():
    # Try to load a sample image - you can replace this with your own image path
    # For demonstration, we'll create a simple image if no image exists
    sample_image_path = "sample_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(sample_image_path):
        # Create a simple colored image
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 50]  # Blue, Green, Red values
        # Add some shapes to make it more interesting
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.circle(img, (150, 150), 50, (0, 0, 255), 3)
        cv2.putText(img, 'Sample Image', (70, 100), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        cv2.imwrite(sample_image_path, img)
        print(f"Created sample image: {sample_image_path}")
    
    # Load the image
    image = cv2.imread(sample_image_path)
    
    if image is None:
        print(f"Error: Could not load image from {sample_image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press
    print("Press any key to close the image window and continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename for the script
    random_script_name = generate_random_filename(".py")
    
    # This would normally save itself with a new random name, 
    # but to avoid infinite recursion, we'll just print the name
    print(f"Random script name would be: {random_script_name}")

if __name__ == "__main__":
    main()
'''
    
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Saved this script with a random name: {random_script_name}")

if __name__ == "__main__":
    main()