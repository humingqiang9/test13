open System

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
