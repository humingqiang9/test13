import cv2
import numpy as np
import os

# Load an image from file.
# For demonstration, we'll create a simple image if a file isn't found.
image_path = 'example_image.jpg' # You can change this to your image path
image = cv2.imread(image_path)

if image is None:
    print(f"Image '{image_path}' not found. Creating a sample image...")
    # Create a sample image: a 300x300 blue square
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = (255, 0, 0) # BGR for blue

# Display the image in a window named 'Image'
cv2.imshow('Image', image)

# Wait for a key press indefinitely
cv2.waitKey(0)

# Destroy all windows created by cv2
cv2.destroyAllWindows()

# Save the (possibly modified or created) image with a random filename
import random
import string
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.jpg'
cv2.imwrite(random_filename, image)
print(f"Image saved as {random_filename}")
