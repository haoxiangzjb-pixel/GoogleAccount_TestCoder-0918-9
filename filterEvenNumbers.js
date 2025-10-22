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