import cv2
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
