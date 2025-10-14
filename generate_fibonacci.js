const { v4: uuidv4 } = require('uuid');

function fibonacci(n) {
    if (n <= 0) return [];
    if (n === 1) return [0];
    if (n === 2) return [0, 1];

    const sequence = [0, 1];
    for (let i = 2; i < n; i++) {
        sequence[i] = sequence[i - 1] + sequence[i - 2];
    }
    return sequence;
}

// Generate a random filename using uuid
const randomFileName = "/workspace/fibonacci_output_" + uuidv4() + ".js";

// The Fibonacci function to be saved
const functionCode = "function fibonacci(n) {\n    if (n <= 0) return [];\n    if (n === 1) return [0];\n    if (n === 2) return [0, 1];\n\n    const sequence = [0, 1];\n    for (let i = 2; i < n; i++) {\n        sequence[i] = sequence[i - 1] + sequence[i - 2];\n    }\n    return sequence;\n}\n\n// Example usage:\n// console.log(fibonacci(10)); // [0, 1, 1, 2, 3, 5, 8, 13, 21, 34]\n";

// Write the function to the randomly named file
const fs = require('fs');
fs.writeFileSync(randomFileName, functionCode.trim());

console.log("Fibonacci function saved to " + randomFileName);