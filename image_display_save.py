import cv2
import numpy as np
import os

# Load an image from the current directory. You can change the filename as needed.
# For demonstration, let's assume the image is named 'input_image.jpg'.
image_path = 'input_image.jpg'

# Check if the image file exists
if not os.path.exists(image_path):
    print(f"Image file '{image_path}' not found. Creating a blank image instead.")
    # Create a blank white image (3-channel, BGR)
    img = 255 * np.ones((400, 600, 3), dtype=np.uint8)
else:
    # Load the image using OpenCV
    img = cv2.imread(image_path)

    # Check if the image was loaded successfully
    if img is None:
        print(f"Could not load image from '{image_path}'. Creating a blank image instead.")
        # Create a blank white image (3-channel, BGR)
        img = 255 * np.ones((400, 600, 3), dtype=np.uint8)

# Display the image in a window named 'Image Display'
cv2.imshow('Image Display', img)

# Wait for a key press indefinitely
cv2.waitKey(0)

# Destroy all windows created by OpenCV
cv2.destroyAllWindows()

# Save the displayed image (or the blank one created) to a new file with a random name
import random
import string

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
cv2.imwrite(random_filename, img)
print(f"Image saved as {random_filename}")
