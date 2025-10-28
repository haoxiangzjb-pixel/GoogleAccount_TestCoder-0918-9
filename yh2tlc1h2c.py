#!/usr/bin/env python3
"""
Web Scraper for Page Titles

This script uses BeautifulSoup to scrape page titles from a given URL or list of URLs.
It saves the results to a text file.
"""

import requests
from bs4 import BeautifulSoup
import sys
import random
import string
from urllib.parse import urljoin, urlparse

def generate_random_filename(extension=".txt"):
    """Generate a random filename with the specified extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}{extension}"

def scrape_page_title(url):
    """
    Scrape the title from a single webpage.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Add scheme if missing
        if not urlparse(url).scheme:
            url = "http://" + url
            
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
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
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    
    return results

def save_results_to_file(results, filename=None):
    """
    Save the scraped titles to a file.
    
    Args:
        results (dict): Dictionary of URL:title pairs
        filename (str): Name of the file to save to. If None, generates a random name.
    """
    if filename is None:
        filename = generate_random_filename(".txt")
    
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Web Page Titles Scraping Results\n")
        f.write("=" * 40 + "\n\n")
        for url, title in results.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 40 + "\n")
    
    print(f"Results saved to: {filename}")

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page with HTML content
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This will likely not have a title
    ]
    
    print("Starting web scraping for page titles...\n")
    
    # Scrape titles from the example URLs
    results = scrape_multiple_pages(urls)
    
    # Save results to a randomly named file
    save_results_to_file(results)
    
    # Also allow command-line arguments for custom URLs
    if len(sys.argv) > 1:
        custom_urls = sys.argv[1:]
        print(f"\nScraping custom URLs from command line: {custom_urls}\n")
        custom_results = scrape_multiple_pages(custom_urls)
        save_results_to_file(custom_results)

if __name__ == "__main__":
    main()