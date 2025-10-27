#!/usr/bin/env python3
"""
Web Scraper to extract page titles using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (url, title)
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            # Send GET request
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            # Parse HTML content
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Extract title tag content
            title_tag = soup.find('title')
            title = title_tag.get_text().strip() if title_tag else "No title found"
            
            titles.append((url, title))
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append((url, "Error retrieving page"))
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append((url, "Error parsing page"))
    
    return titles

def main():
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Test page with HTML content
        'https://example.com',
        'https://httpbin.org/json'   # This won't have a title, good for testing
    ]
    
    print("Scraping page titles...")
    results = scrape_page_titles(urls)
    
    print("\nScraped Titles:")
    print("-" * 50)
    for url, title in results:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)

if __name__ == "__main__":
    main()