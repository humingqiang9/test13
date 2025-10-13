from selenium import webdriver
from selenium.webdriver.common.by import By
import time

# Initialize the driver (this will open a new browser window)
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")

    # Optional: Wait a few seconds to see the page
    time.sleep(5)

finally:
    # Close the browser
    driver.quit()
