const { add } = require('../src/utils');

describe('Utils', function() {
  describe('add', function() {
    it('should add two numbers correctly', function() {
      const result = add(2, 3);
      if (result !== 5) {
        throw new Error(`Expected 5, got ${result}`);
      }
    });

    it('should handle negative numbers', function() {
      const result = add(-1, 1);
      if (result !== 0) {
        throw new Error(`Expected 0, got ${result}`);
      }
    });
  });
});