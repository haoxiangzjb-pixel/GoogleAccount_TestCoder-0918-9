const { add, subtract, multiply } = require('./math_functions');
const { expect } = require('chai');

describe('Math Functions', function() {
    describe('add()', function() {
        it('should add two positive numbers correctly', function() {
            const result = add(2, 3);
            expect(result).to.equal(5);
        });

        it('should add a positive and negative number correctly', function() {
            const result = add(5, -2);
            expect(result).to.equal(3);
        });

        it('should add zero to a number correctly', function() {
            const result = add(7, 0);
            expect(result).to.equal(7);
        });
    });

    describe('subtract()', function() {
        it('should subtract two positive numbers correctly', function() {
            const result = subtract(5, 3);
            expect(result).to.equal(2);
        });

        it('should subtract with a negative result', function() {
            const result = subtract(3, 5);
            expect(result).to.equal(-2);
        });

        it('should subtract zero from a number correctly', function() {
            const result = subtract(7, 0);
            expect(result).to.equal(7);
        });
    });

    describe('multiply()', function() {
        it('should multiply two positive numbers correctly', function() {
            const result = multiply(3, 4);
            expect(result).to.equal(12);
        });

        it('should multiply with a negative number correctly', function() {
            const result = multiply(5, -2);
            expect(result).to.equal(-10);
        });

        it('should multiply by zero correctly', function() {
            const result = multiply(7, 0);
            expect(result).to.equal(0);
        });
    });
});