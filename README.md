# Vue Computed Property Filter Example

This project demonstrates how to use a computed property in Vue to filter a list and save the filtered results to a file with a random name.

## Files Included

1. `vue-filter-component.js` - A Vue component with:
   - A reactive list of items
   - A computed property that filters the list based on category and price
   - A function to save the filtered list to a file with a random name

2. `demo.html` - An HTML file that demonstrates the functionality with a simple UI

## How It Works

1. The `filteredItems` computed property automatically updates when either the filter category or max price changes
2. The `saveToFile` function creates a JSON file with a random name using `Math.random().toString(36).substring(2, 10)`
3. The file is then downloaded to the user's browser

## Usage

Open `demo.html` in a browser to see the functionality in action. You can change the filter criteria and click "Save Filtered List to File" to download the filtered results.