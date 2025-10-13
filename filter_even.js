// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
  if (!Array.isArray(arr)) {
    throw new Error('Input must be an array');
  }
  return arr.filter(num => typeof num === 'number' && num % 2 === 0);
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(numbers);
console.log(evenNumbers); // Output: [2, 4, 6, 8, 10]

// Save the result to a randomly named file
const fs = require('fs');
const outputFileName = '/workspace/output_' + Math.random().toString(36).substring(2, 15) + '.txt';
fs.writeFileSync(outputFileName, evenNumbers.join(', '));
console.log(`Filtered even numbers saved to: \${outputFileName}`);
