// F# Program to process a list of numbers

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Function to calculate the sum of squares
let sumOfSquares lst = 
    lst 
    |> List.map (fun x -> x * x) 
    |> List.sum

// Function to filter even numbers
let evenNumbers lst = 
    lst 
    |> List.filter (fun x -> x % 2 = 0)

// Function to calculate the average
let average lst =
    if List.isEmpty lst then 0.0
    else 
        lst 
        |> List.sum 
        |> fun sum -> (float sum) / (float (List.length lst))

// Processing the list
let processedResults = 
    sprintf "Original list: %A\nSum of squares: %d\nEven numbers: %A\nAverage: %.2f" 
        numbers 
        (sumOfSquares numbers) 
        (evenNumbers numbers) 
        (average numbers)

// Print the results
printfn "%s" processedResults

// Save results to a file (in a real scenario, you'd use File.WriteAllText)
// For this example, we'll just print that we're saving
printfn "\nProcessing complete!"