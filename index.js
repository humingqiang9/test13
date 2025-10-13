const fs = require('fs');
const path = require('path');
const { filterEvenNumbers } = require('./filter_even');

const inputArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
console.log('Input array:', inputArray);

try {
  const evenNumbers = filterEvenNumbers(inputArray);
  console.log('Filtered even numbers:', evenNumbers);

  // Generate a random filename
  const randomFileName = path.join('/workspace', `filtered_evens_${Math.floor(Math.random() * 10000)}.json`);

  // Write the result to the file
  fs.writeFileSync(randomFileName, JSON.stringify(evenNumbers, null, 2));
  console.log(`Filtered numbers saved to: ${randomFileName}`);
} catch (error) {
  console.error('An error occurred:', error.message);
}