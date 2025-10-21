#!/usr/bin/env python3
"""
Auto-generated script to scrape page titles from URLs.
"""

import requests
from bs4 import BeautifulSoup


def get_page_title(url):
    """Get the title of a webpage."""
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
        }
        response = requests.get(url, headers=headers)
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        return title_tag.get_text().strip() if title_tag else "No title found"
    except Exception as e:
        return f"Error: {e}"


# Example usage
if __name__ == "__main__":
    url = input("Enter URL to scrape title: ")
    print(f"Title: {get_page_title(url)}")
