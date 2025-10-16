import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image (a simple colored rectangle)
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 100, 50]  # Blue, Green, Red values
    
    # Draw a rectangle
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    print("Created sample image")

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the content for the new Python file
    script_content = f'''import cv2
import numpy as np

# This script was randomly generated

def load_and_process_image():
    # Create a sample image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 100, 50]  # Blue, Green, Red values
    
    # Draw a rectangle
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(img, 'Randomly Generated', (60, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.6, (255, 255, 255), 2)
    
    print("Image created successfully")
    
    # Save the image to verify it works
    cv2.imwrite('sample_output.jpg', img)
    print("Image saved as sample_output.jpg")

if __name__ == "__main__":
    load_and_process_image()
'''

    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script successfully saved to {random_filename}")
    
    # Verify the file was created
    if os.path.exists(random_filename):
        print(f"Verification: File {random_filename} exists and contains {os.path.getsize(random_filename)} bytes")
    else:
        print(f"Error: File {random_filename} was not created")

if __name__ == "__main__":
    main()