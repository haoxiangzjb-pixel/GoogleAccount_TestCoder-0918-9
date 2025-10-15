open System
open System.IO
open System.Text

// Function to generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let randomString = 
        [1..12] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> System.String
    sprintf "%s%s" randomString extension

// Process a list of numbers - for example, filter even numbers and calculate their squares
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x % 2 = 0)  // Keep only even numbers
    |> List.map (fun x -> x * x)         // Calculate square of each number
    |> List.sort                         // Sort the results

// Main program
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 11; 12; 13; 14; 15; 16; 17; 18; 19; 20]

printfn "Original numbers: %A" numbers

let processedNumbers = processNumbers numbers

printfn "Processed numbers (even numbers squared and sorted): %A" processedNumbers

// Generate a random filename with .txt extension
let fileName = generateRandomFileName ".txt"

// Write the results to the file
let content = sprintf "Original numbers: %A\nProcessed numbers (even numbers squared and sorted): %A" numbers processedNumbers
File.WriteAllText(fileName, content, Encoding.UTF8)

printfn "Results saved to file: %s" fileName