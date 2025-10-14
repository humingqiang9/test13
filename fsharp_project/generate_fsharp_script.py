import random
import string
import os

# Define the F# program as a string
fsharp_code = '''open System

// Function to process a list of numbers: calculate sum and count of even numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let evenCount = numbers |> List.filter (fun x -> x % 2 = 0) |> List.length
    (sum, evenCount)

[<EntryPoint>]
let main argv =
    // Example list of numbers
    let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    let total, evens = processNumbers numbers
    printfn "Sum of all numbers: %d" total
    printfn "Count of even numbers: %d" evens
    0 // Return success code
'''

def generate_random_filename(ext=".fs"):
    """Generates a random filename."""
    letters = string.ascii_lowercase
    return "".join(random.choice(letters) for i in range(10)) + ext

# Generate a random filename
random_filename = generate_random_filename()

# Write the F# code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(fsharp_code)

print(f"F# program has been written to {random_filename}")