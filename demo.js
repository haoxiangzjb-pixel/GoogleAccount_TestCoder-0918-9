// Demo file to show how to use the filterEvenNumbers function

// Since we're in the same file for this demo, we'll define the function here:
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
    const fs = require('fs');
    fs.writeFileSync(filePath, jsonString);
    
    console.log(`Even numbers [${evenNumbers}] have been saved to ${filePath}`);
    
    return randomFileName;
}

// Example usage:
console.log("Example 1: Filtering even numbers from [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]");
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const fileName = filterEvenNumbersAndSave(numbers);
console.log(`Created file: ${fileName}\n`);

console.log("Example 2: Filtering even numbers from [11, 12, 13, 14, 15, 16, 17, 18]");
const moreNumbers = [11, 12, 13, 14, 15, 16, 17, 18];
const fileName2 = filterEvenNumbersAndSave(moreNumbers);
console.log(`Created file: ${fileName2}\n`);

console.log("Example 3: Filtering even numbers from [1, 3, 5, 7] (all odd numbers)");
const oddNumbers = [1, 3, 5, 7];
const fileName3 = filterEvenNumbersAndSave(oddNumbers);
console.log(`Created file: ${fileName3}\n`);