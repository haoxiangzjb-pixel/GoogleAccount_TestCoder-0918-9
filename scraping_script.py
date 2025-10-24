#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string


def scrape_page_title(url):
    """
    Scrape the title of a web page given its URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The page title or an error message
    """
    try:
        # Send a GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching the page: {e}"
    except Exception as e:
        return f"An error occurred: {e}"


def generate_random_filename():
    """
    Generate a random filename with .py extension.
    
    Returns:
        str: A random filename
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"scraped_titles_{random_string}.py"


def main():
    """
    Main function to run the scraper.
    """
    print("Page Title Scraper")
    print("=" * 20)
    
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",       # Example domain
    ]
    
    results = {}
    
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving results to: {random_filename}")
    
    # Save the results to a file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write("# Scraped Page Titles\n")
        f.write("titles = {\n")
        for url, title in results.items():
            f.write(f"    '{url}': '{title}',\n")
        f.write("}\n")
        
        f.write("\nif __name__ == '__main__':\n")
        f.write("    for url, title in titles.items():\n")
        f.write("        print(f'{url}: {title}')\n")
    
    print(f"Script saved as {random_filename}")


if __name__ == "__main__":
    main()