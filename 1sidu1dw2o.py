from selenium import webdriver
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
