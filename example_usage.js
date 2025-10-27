// Example of how to use the filterAndSaveEvenNumbers function in another file

const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

// Test with different arrays
console.log('=== Test 1: Mixed numbers ===');
const numbers1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const result1 = filterAndSaveEvenNumbers(numbers1);
console.log('Result:', result1);
console.log('');

console.log('=== Test 2: Array with non-numeric values ===');
const mixedArray = [1, 2, 'hello', 4, 5.5, 6, 'world', 8, 9, 10];
const result2 = filterAndSaveEvenNumbers(mixedArray);
console.log('Result:', result2);
console.log('');

console.log('=== Test 3: Array with negative numbers ===');
const negativeNumbers = [-4, -3, -2, -1, 0, 1, 2, 3, 4];
const result3 = filterAndSaveEvenNumbers(negativeNumbers);
console.log('Result:', result3);
console.log('');

console.log('=== Test 4: Array with odd numbers only ===');
const oddNumbers = [1, 3, 5, 7, 9, 11];
const result4 = filterAndSaveEvenNumbers(oddNumbers);
console.log('Result:', result4);
console.log('');

console.log('=== Test 5: Error handling - non-array input ===');
try {
  filterAndSaveEvenNumbers("not an array");
} catch (error) {
  console.log('Error caught as expected:', error.message);
}