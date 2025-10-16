import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image (using a placeholder - you can replace this with your image path)
    # For demonstration purposes, we'll create a simple image if no image exists
    try:
        # Create a sample image (a simple colored rectangle)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 50]  # Blue, Green, Red values
        
        # Draw a rectangle
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        
        print("Created sample image")
    except Exception as e:
        print(f"Error creating sample image: {e}")
        return

    # Display the image
    cv2.imshow('Loaded Image', img)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script to the randomly named file
    script_content = '''import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image (using a placeholder - you can replace this with your image path)
    try:
        # Create a sample image (a simple colored rectangle)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 50]  # Blue, Green, Red values
        
        # Draw a rectangle
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        
        print("Created sample image")
    except Exception as e:
        print(f"Error creating sample image: {e}")
        return

    # Display the image
    cv2.imshow('Loaded Image', img)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write("""import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image (using a placeholder - you can replace this with your image path)
    try:
        # Create a sample image (a simple colored rectangle)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 50]  # Blue, Green, Red values
        
        # Draw a rectangle
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        
        print("Created sample image")
    except Exception as e:
        print(f"Error creating sample image: {e}")
        return

    # Display the image
    cv2.imshow('Loaded Image', img)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

if __name__ == "__main__":
    main()""")
    
    print(f"Script saved to {random_filename}")

if __name__ == "__main__":
    main()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_filename}")

if __name__ == "__main__":
    main()