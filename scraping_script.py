#!/usr/bin/env python3
"""
Web scraping script to extract page titles using BeautifulSoup.
This script will fetch a webpage and extract its title.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title of a webpage given its URL.
    
    Args:
        url (str): The URL of the webpage to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching the webpage: {str(e)}"
    except Exception as e:
        return f"An error occurred: {str(e)}"

def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension.
    
    Args:
        extension (str): The file extension to use
        
    Returns:
        str: A random filename
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    """
    Main function to demonstrate the scraping functionality.
    """
    # Example URL to scrape
    example_url = "https://httpbin.org/html"  # A test page with HTML content
    
    print("Web Scraping Tool - Page Title Extractor")
    print("=" * 40)
    
    # Automatically use the default URL without user input
    url = example_url
    
    print(f"Scraping title from: {url}")
    title = scrape_page_title(url)
    print(f"Page title: {title}")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename(".py")
    print(f"\nGenerated random filename: {random_filename}")
    
    # Save this script with a random name
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    main()