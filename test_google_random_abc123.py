from selenium import webdriver
from selenium.webdriver.firefox.service import Service
from webdriver_manager.firefox import GeckoDriverManager
import time

def main():
    # Setup Firefox driver with webdriver-manager
    try:
        print("Setting up Firefox driver...")
        service = Service(GeckoDriverManager().install())
        options = webdriver.FirefoxOptions()
        options.add_argument('--headless')  # Run in background
        driver = webdriver.Firefox(service=service, options=options)
        
        print("Opening Google...")
        driver.get("https://www.google.com")
        
        # Wait a bit to see the page load
        time.sleep(3)
        
        # Print the title of the page
        print(f"Page title: {driver.title}")
        
        # Verify that 'Google' is in the title
        assert "Google" in driver.title
        
        print("Selenium test completed successfully!")
        
    except Exception as e:
        print(f"An error occurred: {e}")
        
    finally:
        try:
            driver.quit()
            print("Driver closed.")
        except:
            print("Could not close driver.")

if __name__ == "__main__":
    main()