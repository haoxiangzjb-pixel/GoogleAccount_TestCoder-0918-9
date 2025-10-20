import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
import time

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test():
    """Create the Selenium test code"""
    selenium_code = '''
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
import time

# Initialize the Chrome driver with webdriver-manager
service = Service(ChromeDriverManager().install())
driver = webdriver.Chrome(service=service)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(3)
    
    # Verify we're on the Google page by checking the title
    assert "Google" in driver.title
    
    print("Successfully opened Google!")
    
finally:
    # Close the browser
    driver.quit()
'''
    return selenium_code.strip()

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Get the Selenium test code
    test_code = create_selenium_test()
    
    # Write the test code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(test_code)
    
    print(f"Selenium test saved to: {random_filename}")
    
    # Run the test to verify it works
    import subprocess
    result = subprocess.run(['python', random_filename], capture_output=True, text=True)
    print("Test output:", result.stdout)
    if result.stderr:
        print("Test errors:", result.stderr)

if __name__ == "__main__":
    main()