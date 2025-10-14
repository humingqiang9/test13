// F# Script for processing a list of numbers
open System

// Function to calculate the sum of squares of positive numbers
let sumOfSquaresOfPositives numbers =
    numbers
    |> List.filter (fun x -> x > 0)
    |> List.map (fun x -> x * x)
    |> List.sum

// Example list of numbers
let numbers = [ -2; 4; -5; 6; 0; 3; -1; 8 ]

// Process the list
let result = sumOfSquaresOfPositives numbers

// Print the result
printfn "The input list is: %A" numbers
printfn "The sum of squares of positive numbers is: %d" result

// Save the result to a file
let fileName = "result_" + DateTime.Now.ToString("yyyyMMddHHmmss") + ".txt"
let outputContent = sprintf "Input: %A\nOutput (Sum of squares of positives): %d" numbers result
System.IO.File.WriteAllText(fileName, outputContent)

printfn "Result saved to %s" fileName