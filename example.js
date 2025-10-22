// Import the function from the other file
const fs = require('fs');
const path = require('path');

// Define the function directly since it's in the same file for this example
/**
 * Filters even numbers from an array and saves them to a randomly named file
 * @param {number[]} array - The input array of numbers
 * @param {string} [directory='/workspace'] - The directory to save the file in
 * @returns {string} - The name of the file that was created
 */
function filterEvenNumbersAndSave(array, directory = '/workspace') {
    // Filter even numbers from the array
    const evenNumbers = array.filter(num => num % 2 === 0);
    
    // Generate a random filename
    const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
    const filePath = `${directory}/${randomFileName}`;
    
    // Convert the array to JSON string
    const jsonString = JSON.stringify(evenNumbers, null, 2);
    
    // Write the JSON string to the file
    fs.writeFileSync(filePath, jsonString);
    
    console.log(`Even numbers [${evenNumbers}] have been saved to ${filePath}`);
    
    return randomFileName;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const fileName = filterEvenNumbersAndSave(numbers);

console.log(`Created file: ${fileName}`);

// Let's run it multiple times to see different random file names
console.log("\nRunning the function multiple times to demonstrate random file names:");
for (let i = 0; i < 3; i++) {
    const testArray = [i, i+1, i+2, i+3, i+4];
    const newFileName = filterEvenNumbersAndSave(testArray);
    console.log(`Created: ${newFileName}`);
}