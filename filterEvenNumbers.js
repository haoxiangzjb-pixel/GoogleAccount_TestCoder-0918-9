// Function to filter even numbers from an array and save to a randomly named file
const fs = require('fs');
const path = require('path');

function filterAndSaveEvenNumbers(inputArray) {
  // Validate input
  if (!Array.isArray(inputArray)) {
    throw new Error('Input must be an array');
  }
  
  // Filter even numbers from the input array
  const evenNumbers = inputArray.filter(num => {
    // Check if the element is a number before filtering
    return typeof num === 'number' && num % 2 === 0;
  });
  
  // Generate a random filename
  const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 1000000)}.json`;
  const filePath = path.join(__dirname, randomFileName);
  
  try {
    // Convert the array to JSON string
    const jsonString = JSON.stringify(evenNumbers, null, 2);
    
    // Write the even numbers to the file
    fs.writeFileSync(filePath, jsonString);
    
    console.log(`Even numbers filtered and saved to: ${filePath}`);
    console.log(`Filtered even numbers: [${evenNumbers.join(', ')}]`);
    
    return {
      evenNumbers: evenNumbers,
      filePath: filePath,
      fileName: randomFileName
    };
  } catch (error) {
    console.error('Error writing to file:', error);
    throw error;
  }
}

// Example usage:
try {
  const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
  const result = filterAndSaveEvenNumbers(numbers);
} catch (error) {
  console.error('Error:', error.message);
}

module.exports = { filterAndSaveEvenNumbers };