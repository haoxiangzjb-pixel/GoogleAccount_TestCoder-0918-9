const { expect } = require('chai');
const { addNumbers } = require('./utils');

describe('addNumbers function', () => {
    it('should add two positive numbers correctly', () => {
        const result = addNumbers(2, 3);
        expect(result).to.equal(5);
    });

    it('should add two negative numbers correctly', () => {
        const result = addNumbers(-2, -3);
        expect(result).to.equal(-5);
    });

    it('should add a positive and negative number correctly', () => {
        const result = addNumbers(5, -3);
        expect(result).to.equal(2);
    });

    it('should handle decimal numbers correctly', () => {
        const result = addNumbers(2.5, 3.7);
        expect(result).to.equal(6.2);
    });

    it('should throw an error when first argument is not a number', () => {
        expect(() => addNumbers('a', 3)).to.throw('Both arguments must be numbers');
    });

    it('should throw an error when second argument is not a number', () => {
        expect(() => addNumbers(3, null)).to.throw('Both arguments must be numbers');
    });
});