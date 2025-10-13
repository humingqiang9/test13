// save_to_random_file.js
const fs = require('fs');
const path = require('path');

// Import the filter function
const { filterEvenNumbers } = require('./filter_even.js');

// Function to generate a random filename
function generateRandomFilename(ext = '.txt') {
  const timestamp = Date.now();
  const randomNum = Math.floor(Math.random() * 1000);
  return `output_${timestamp}_${randomNum}${ext}`;
}

// Input data
const inputArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(inputArray);

// Generate a random filename
const randomFileName = generateRandomFilename('.json'); // Using .json for structured data
const filePath = path.join('/workspace', randomFileName);

// Prepare data to save
const dataToSave = {
  originalArray: inputArray,
  filteredEvenNumbers: evenNumbers,
  description: "This file contains the result of filtering even numbers from an example array."
};

// Write the data to the randomly named file
fs.writeFileSync(filePath, JSON.stringify(dataToSave, null, 2));
console.log(`Filtered data saved to ${filePath}`);