from selenium import webdriver
from selenium.webdriver.firefox.service import Service
from webdriver_manager.firefox import GeckoDriverManager
import time
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"test_google_{random_string}.py"

def main():
    # Setup Firefox driver with webdriver-manager
    service = Service(GeckoDriverManager().install())
    options = webdriver.FirefoxOptions()
    options.add_argument('--headless')  # Run in background
    driver = webdriver.Firefox(service=service, options=options)
    
    try:
        # Open Google
        print("Opening Google...")
        driver.get("https://www.google.com")
        
        # Wait a bit to see the page load
        time.sleep(2)
        
        # Print the title of the page
        print(f"Page title: {driver.title}")
        
        # Verify that 'Google' is in the title
        assert "Google" in driver.title
        
        print("Selenium test completed successfully!")
        
    except Exception as e:
        print(f"An error occurred: {e}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    main()