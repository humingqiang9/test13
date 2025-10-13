import cv2
import numpy as np
import os

# Load an image from file
# For this example, we'll create a simple synthetic image if a file isn't provided.
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 105, 180] # Pink background
cv2.rectangle(image, (100, 100), (200, 200), (0, 255, 0), -1) # Green square

# Display functionality removed for non-GUI environment
print("Image generated in memory.")

# Save the image as a new randomly named .py file
# Note: This is unusual, as .py files are for Python code, not images.
# OpenCV saves images in formats like .png, .jpg, etc.
# This script will save the *image data* into a new file with a .py extension.
import random
import string

random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
random_filename = f"{random_name}.py"

# Writing the image data as a numpy array saved with numpy is not standard for a .py file.
# A more appropriate action would be to save as an image file like .png or .jpg.
# However, to strictly follow the request, we save it with a .py extension using imencode.
success, encoded_image = cv2.imencode('.png', image)
if success:
    with open(random_filename, 'wb') as f:
        f.write(encoded_image.tobytes())

print(f"Image displayed and saved to {random_filename}")
