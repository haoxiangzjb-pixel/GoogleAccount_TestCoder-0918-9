#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script uses BeautifulSoup to scrape page titles from a given URL.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
    
    Returns:
        str: The page title or an error message
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Make the request to the URL
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            # Get the text content of the title tag and strip whitespace
            title = title_tag.get_text().strip()
            return title
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Request error: {str(e)}"
    except Exception as e:
        return f"Error: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs
    
    Args:
        urls (list): List of URLs to scrape
    
    Returns:
        dict: Dictionary with URLs as keys and titles as values
    """
    results = {}
    
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
        
        # Be respectful and add a small delay between requests
        time.sleep(1)
    
    return results

def save_results_to_file(results, filename="scraped_titles.txt"):
    """
    Save the scraped results to a text file
    
    Args:
        results (dict): Dictionary of URLs and their titles
        filename (str): Name of the output file
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles\n")
        f.write("="*50 + "\n\n")
        
        for url, title in results.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"Results saved to {filename}")

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",       # Example domain
        "https://httpbin.org/headers"  # This won't have a title, good test case
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_multiple_pages(urls)
    
    # Save results to a file
    save_results_to_file(results)
    
    print("\nScraping completed!")
    print("\nSummary:")
    for url, title in results.items():
        print(f"- {url}: {title}")

if __name__ == "__main__":
    main()