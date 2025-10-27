# Filter Even Numbers Function

This JavaScript function filters even numbers from an array and saves them to a randomly named JSON file.

## Features

- Filters even numbers from an input array
- Generates a random filename for the output
- Saves the filtered numbers as a JSON file
- Includes error handling and input validation
- Only processes numeric values in the array

## Usage

```javascript
const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const result = filterAndSaveEvenNumbers(numbers);

console.log(result); 
// Output: { 
//   evenNumbers: [2, 4, 6, 8, 10], 
//   filePath: '/workspace/even_numbers_1234567890_123456.json', 
//   fileName: 'even_numbers_1234567890_123456.json' 
// }
```

## Function Details

- The function validates that the input is an array
- It filters out non-numeric values before checking if they are even
- The output file is saved in the same directory as the script
- The filename follows the pattern: `even_numbers_${timestamp}_${randomNumber}.json`

## Example

When running the example in the script with the array [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15], it will create a JSON file containing [2, 4, 6, 8, 10, 12, 14].