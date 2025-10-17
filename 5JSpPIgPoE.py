import cv2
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
