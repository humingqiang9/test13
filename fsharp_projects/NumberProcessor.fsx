// F# Script for processing a list of numbers
open System

// Define a list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the list: filter even numbers, square them, and sum the result
let processedResult =
    numbers
    |> List.filter (fun x -> x % 2 = 0)  // Keep only even numbers
    |> List.map (fun x -> x * x)         // Square each even number
    |> List.sum                          // Sum the squared numbers

// Print the original list and the result
printfn "Original list: %A" numbers
printfn "Sum of squares of even numbers: %d" processedResult

// Write the result to a file with a random name
let random = Random()
let fileName = sprintf "/workspace/fsharp_projects/result_%d.txt" (random.Next(10000, 99999))
let content = sprintf "Original list: %A\nSum of squares of even numbers: %d" numbers processedResult
System.IO.File.WriteAllText(fileName, content)

printfn "Result saved to %s" fileName