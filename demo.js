// Demo file to showcase the even number filtering function
const { filterAndSaveEvenNumbers } = require('./evenNumberFilter');

console.log('Testing the even number filter function...\n');

// Test case 1: Basic array
console.log('Test 1: Basic array');
const testArray1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const result1 = filterAndSaveEvenNumbers(testArray1);
console.log(`Found ${result1.evenNumbers.length} even numbers: [${result1.evenNumbers.join(', ')}]\n`);

// Test case 2: Array with negative numbers
console.log('Test 2: Array with negative numbers');
const testArray2 = [-4, -3, -2, -1, 0, 1, 2, 3, 4];
const result2 = filterAndSaveEvenNumbers(testArray2);
console.log(`Found ${result2.evenNumbers.length} even numbers: [${result2.evenNumbers.join(', ')}]\n`);

// Test case 3: Array with mixed data types (function should handle gracefully)
console.log('Test 3: Array with mixed data types');
const testArray3 = [1, 2, 'hello', 4, null, 6, undefined, 8, true, 10];
const result3 = filterAndSaveEvenNumbers(testArray3);
console.log(`Found ${result3.evenNumbers.length} even numbers: [${result3.evenNumbers.join(', ')}]\n`);

// Test case 4: Large array
console.log('Test 4: Large array');
const testArray4 = Array.from({length: 100}, (_, i) => i + 1); // Array with numbers 1 to 100
const result4 = filterAndSaveEvenNumbers(testArray4);
console.log(`Found ${result4.evenNumbers.length} even numbers from 1 to 100\n`);

console.log('All tests completed! Check the generated JSON files for details.');