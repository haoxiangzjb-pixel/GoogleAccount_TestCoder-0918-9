// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        // Check if the element is a number and is even
        return typeof num === 'number' && Number.isInteger(num) && num % 2 === 0;
    });
}

// Function to save filtered even numbers to a random named file
function saveEvenNumbersToFile(arr, fs) {
    const evenNumbers = filterEvenNumbers(arr);
    const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
    
    // Convert to JSON string
    const data = JSON.stringify(evenNumbers, null, 2);
    
    // Write to file
    fs.writeFileSync(randomFileName, data);
    
    console.log(`Even numbers saved to ${randomFileName}`);
    return randomFileName;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('Original array:', numbers);
console.log('Even numbers:', filterEvenNumbers(numbers));

// If running in Node.js environment
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { filterEvenNumbers, saveEvenNumbersToFile };
}