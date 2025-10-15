#!/usr/bin/env python3
"""
Web Page Title Scraper
This script scrapes titles from web pages using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def scrape_page_title(url):
    """
    Scrape the title from a given URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or an error message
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
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    results = {}
    for url in urls:
        title = scrape_page_title(url)
        results[url] = title
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    return results

if __name__ == "__main__":
    # Example URLs to scrape
    example_urls = [
        "https://httpbin.org/html",
        "https://example.com",
        "https://www.python.org"
    ]
    
    print("Scraping page titles...")
    results = scrape_multiple_pages(example_urls)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"\nResults would be saved to: {random_filename}")