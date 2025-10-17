import cv2
import numpy as np
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Create a sample image if no image exists
    sample_img_path = "sample_image.jpg"
    sample_img = np.zeros((100, 100, 3), dtype=np.uint8)  # Smaller image to keep file size reasonable
    sample_img[:] = [255, 100, 0]  # Blue color background
    cv2.rectangle(sample_img, (25, 25), (75, 75), (0, 255, 0), 2)  # Green rectangle
    cv2.putText(sample_img, 'Img', (35, 55), cv2.FONT_HERSHEY_SIMPLEX, 0.5, (255, 255, 255), 1)
    cv2.imwrite(sample_img_path, sample_img)
    
    # Load an image
    image = cv2.imread(sample_img_path)
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    print("Image loaded successfully.")
    
    # Generate a random filename with .py extension
    random_filename = generate_random_filename(".py")
    
    # Convert image to a Python representation and save to .py file
    with open(random_filename, 'w') as f:
        f.write("# Image data saved as Python file\n")
        f.write("import numpy as np\n\n")
        f.write(f"# Image shape: {image.shape}\n")
        f.write("image_data = np.array([\n")
        
        # Write the image array data
        for i, row in enumerate(image):
            f.write("    [")
            for j, pixel in enumerate(row):
                if j > 0:
                    f.write(", ")
                f.write(str(pixel.tolist()))
            f.write("]")
            if i < len(image) - 1:
                f.write(",")
            f.write("\n")
        f.write("], dtype=np.uint8)\n")
        
        f.write("\n# To use the image:\n")
        f.write("# import cv2\n")
        f.write("# cv2.imshow('Restored Image', image_data)\n")
        f.write("# cv2.waitKey(0)\n")
        f.write("# cv2.destroyAllWindows()\n")
    
    print(f"Image data saved successfully as Python file: {random_filename}")

if __name__ == "__main__":
    main()