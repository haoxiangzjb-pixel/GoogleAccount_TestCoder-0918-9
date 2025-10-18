const { expect } = require('chai');
const { add } = require('./addFunction');

describe('Add Function', function() {
  it('should add two positive numbers correctly', function() {
    const result = add(2, 3);
    expect(result).to.equal(5);
  });

  it('should add two negative numbers correctly', function() {
    const result = add(-2, -3);
    expect(result).to.equal(-5);
  });

  it('should add a positive and negative number correctly', function() {
    const result = add(5, -3);
    expect(result).to.equal(2);
  });

  it('should handle zero correctly', function() {
    const result = add(0, 5);
    expect(result).to.equal(5);
  });
});