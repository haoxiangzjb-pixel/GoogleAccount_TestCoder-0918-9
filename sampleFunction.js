/**
 * A sample function that adds two numbers
 * @param {number} a - First number
 * @param {number} b - Second number
 * @returns {number} Sum of a and b
 */
function addNumbers(a, b) {
    if (typeof a !== 'number' || typeof b !== 'number') {
        throw new Error('Both parameters must be numbers');
    }
    return a + b;
}

/**
 * A sample function that checks if a string is palindrome
 * @param {string} str - Input string
 * @returns {boolean} True if string is palindrome, false otherwise
 */
function isPalindrome(str) {
    if (typeof str !== 'string') {
        throw new Error('Parameter must be a string');
    }
    const normalized = str.toLowerCase();
    return normalized === normalized.split('').reverse().join('');
}

module.exports = { addNumbers, isPalindrome };