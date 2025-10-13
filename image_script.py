import cv2
import numpy as np
import os

# Load an image from the workspace directory. You might need to change this path.
image_path = 'path/to/your/image.jpg'  # Replace with your actual image path
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image from {image_path}")
else:
    # Display the image in a window named 'Image'
    cv2.imshow('Image', image)
    print("Press any key on the image window to close it and save the script.")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window

    # Save the loaded image to a new file with a random name
    # Generate a random filename
    random_filename = f"output_image_{np.random.randint(10000, 99999)}.jpg"
    success = cv2.imwrite(random_filename, image)

    if success:
        print(f"Image saved as {random_filename}")
    else:
        print("Failed to save the image.")