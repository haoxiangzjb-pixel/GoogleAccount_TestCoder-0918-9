import cv2
import numpy as np
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Generate the content for the OpenCV script
    script_content = '''import cv2
import numpy as np
import random
import string

# Load an image
image = cv2.imread('sample_image.jpg')

if image is None:
    print("Error: Could not load image.")
    exit()

# Display the image
cv2.imshow('Loaded Image', image)
print("Displaying image. Press any key in the image window to continue...")
cv2.waitKey(0)  # Wait for a key press
cv2.destroyAllWindows()  # Close the image window

# Save the image with a random filename
random_name = ''.join(random.choices('abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789', k=10))
cv2.imwrite(random_name + '.jpg', image)
print(f"Image saved as: {random_name}.jpg")
'''
    
    # Generate a random filename with .py extension
    random_script_filename = generate_random_filename(".py")
    
    # Write the script content to the randomly named file
    with open(random_script_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script created successfully as: {random_script_filename}")

if __name__ == "__main__":
    main()