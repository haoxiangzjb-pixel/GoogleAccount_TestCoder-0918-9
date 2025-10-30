// Function to filter even numbers from an array and save to a randomly named file
const fs = require('fs');
const path = require('path');

/**
 * Filters even numbers from an array and saves them to a randomly named JSON file
 * @param {number[]} inputArray - The array of numbers to filter
 * @param {string} [outputDir] - Optional output directory (defaults to current directory)
 * @returns {object} Object containing the file path and the filtered even numbers
 */
function filterAndSaveEvenNumbers(inputArray, outputDir = __dirname) {
  // Validate input
  if (!Array.isArray(inputArray)) {
    throw new Error('Input must be an array');
  }
  
  // Filter even numbers from the input array
  const evenNumbers = inputArray.filter(num => {
    if (typeof num !== 'number') {
      console.warn(`Warning: Non-numeric value found and skipped: ${num}`);
      return false;
    }
    return num % 2 === 0;
  });
  
  // Generate a random filename
  const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
  const filePath = path.join(outputDir, randomFileName);
  
  // Create the content to save
  const content = {
    originalArray: inputArray,
    evenNumbers: evenNumbers,
    count: evenNumbers.length,
    timestamp: new Date().toISOString()
  };
  
  // Write the content to the file
  fs.writeFileSync(filePath, JSON.stringify(content, null, 2));
  
  console.log(`Even numbers filtered and saved to: ${filePath}`);
  return { filePath, evenNumbers };
}

module.exports = { filterAndSaveEvenNumbers };