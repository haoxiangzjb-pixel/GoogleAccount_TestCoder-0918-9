import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles.append({
                'url': url,
                'title': title
            })
            
            print(f"Scraped: {url} -> {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

def generate_random_filename():
    """
    Generate a random Python filename
    """
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def main():
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Test page with HTML
        'https://example.com',
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_page_titles(urls)
    
    print("\nScraped Titles:")
    for item in titles:
        print(f"URL: {item['url']}")
        print(f"Title: {item['title']}\n")
    
    # Save the results to a file
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write('# Scraped Page Titles\n')
        f.write('titles_data = [\n')
        for item in titles:
            f.write(f"    {{'url': '{item['url']}', 'title': '{item['title']}'}},\n")
        f.write(']\n')
        
    print(f"Results saved to {random_filename}")

if __name__ == "__main__":
    main()