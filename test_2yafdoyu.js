const { expect } = require('chai');
const { addNumbers, isPalindrome } = require('./sampleFunction');

// Configure chai for use with Mocha
const chai = require('chai');

describe('Sample Function Tests', function() {
    describe('addNumbers function', function() {
        it('should add two positive numbers correctly', function() {
            const result = addNumbers(2, 3);
            expect(result).to.equal(5);
        });

        it('should add two negative numbers correctly', function() {
            const result = addNumbers(-2, -3);
            expect(result).to.equal(-5);
        });

        it('should add a positive and negative number correctly', function() {
            const result = addNumbers(5, -3);
            expect(result).to.equal(2);
        });

        it('should throw an error when first parameter is not a number', function() {
            expect(() => addNumbers('not a number', 5)).to.throw('Both parameters must be numbers');
        });

        it('should throw an error when second parameter is not a number', function() {
            expect(() => addNumbers(5, null)).to.throw('Both parameters must be numbers');
        });
    });

    describe('isPalindrome function', function() {
        it('should return true for a palindrome string', function() {
            const result = isPalindrome('racecar');
            expect(result).to.be.true;
        });

        it('should return true for a palindrome with mixed case', function() {
            const result = isPalindrome('RaceCar');
            expect(result).to.be.true;
        });

        it('should return false for a non-palindrome string', function() {
            const result = isPalindrome('hello');
            expect(result).to.be.false;
        });

        it('should return true for a single character', function() {
            const result = isPalindrome('a');
            expect(result).to.be.true;
        });

        it('should throw an error when parameter is not a string', function() {
            expect(() => isPalindrome(123)).to.throw('Parameter must be a string');
        });
    });
});

// Optional: Add a simple test to verify the test file works
describe('Test file validation', function() {
    it('should successfully run this test', function() {
        expect(true).to.be.true;
    });
});