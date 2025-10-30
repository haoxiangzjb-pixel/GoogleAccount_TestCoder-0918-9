// Function to filter even numbers from an array and save to a randomly named file
const fs = require('fs');
const path = require('path');

function filterAndSaveEvenNumbers(inputArray) {
  // Filter even numbers from the input array
  const evenNumbers = inputArray.filter(num => num % 2 === 0);
  
  // Generate a random filename
  const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
  const filePath = path.join(__dirname, randomFileName);
  
  // Create the content to save
  const content = {
    originalArray: inputArray,
    evenNumbers: evenNumbers,
    count: evenNumbers.length
  };
  
  // Write the content to the file
  fs.writeFileSync(filePath, JSON.stringify(content, null, 2));
  
  console.log(`Even numbers filtered and saved to: ${filePath}`);
  return { filePath, evenNumbers };
}

// Example usage
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
const result = filterAndSaveEvenNumbers(testArray);

module.exports = { filterAndSaveEvenNumbers };