// Function to filter even numbers from an array
function filterEvenNumbers(inputArray) {
    if (!Array.isArray(inputArray)) {
        throw new Error("Input must be an array.");
    }
    return inputArray.filter(num => typeof num === 'number' && num % 2 === 0);
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let randomPart = '';
    for (let i = 0; i < 10; i++) {
        randomPart += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return `/workspace/${randomPart}${extension}`;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(numbers);

const fs = require('fs'); // Import the file system module

const randomFileName = generateRandomFilename('.json'); // Generate a random filename with .json extension
const dataToSave = JSON.stringify(evenNumbers, null, 2); // Convert the array to a formatted JSON string

fs.writeFileSync(randomFileName, dataToSave); // Write the data to the file

console.log("Original array:", numbers);
console.log("Filtered even numbers:", evenNumbers);
console.log(`Filtered numbers saved to ${randomFileName}`);

// Export the function for potential reuse
module.exports = { filterEvenNumbers };
