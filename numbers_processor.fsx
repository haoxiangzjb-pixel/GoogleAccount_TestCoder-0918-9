open System
open System.IO
open System.Text

// Function to generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let randomString = 
        [| 1..10 |] 
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String.Concat
    sprintf "%s%s" randomString extension

// Function to process a list of numbers
let processNumbers numbers avg =
    let sum = List.sum numbers
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    let evenCount = List.filter (fun x -> x % 2 = 0) numbers |> List.length
    let oddCount = List.filter (fun x -> x % 2 <> 0) numbers |> List.length
    
    // Create a summary string
    sprintf """Numbers Processing Results:
Input Numbers: %A
Sum: %d
Average: %.2f
Max: %d
Min: %d
Squared Values: %A
Even Count: %d
Odd Count: %d""" numbers sum avg max min squared evenCount oddCount

// Main execution
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Calculate average manually for integers
let average = (List.sum numbers |> float) / (List.length numbers |> float)

let result = processNumbers numbers average

// Generate a random filename with .txt extension
let randomFileName = generateRandomFileName ".txt"

// Write the results to the file
File.WriteAllText(randomFileName, result, Encoding.UTF8)

printfn "Processing complete!"
printfn "Input numbers: %A" numbers
printfn "Results saved to: %s" randomFileName
printfn "%s" result