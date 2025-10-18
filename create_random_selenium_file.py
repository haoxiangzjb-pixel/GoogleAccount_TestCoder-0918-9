import random
import string

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Create the actual test file with random name
random_filename = create_random_filename()

with open(random_filename, 'w') as f:
    f.write('''from selenium import webdriver
from selenium.webdriver.common.by import By
import time

# Selenium test to open Google
driver = webdriver.Chrome()  # This would need proper setup in a real environment

try:
    driver.get("https://www.google.com")
    time.sleep(2)
    assert "Google" in driver.title
    print("Successfully opened Google and verified the page title")
except Exception as e:
    print(f"An error occurred: {e}")
finally:
    driver.quit()
''')

print(f"Selenium test saved to: {random_filename}")