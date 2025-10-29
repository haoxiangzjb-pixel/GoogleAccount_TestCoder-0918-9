import random
import string
from typing import List, Optional

def generate_random_filename(extension: str) -> str:
    """Generate a random filename with the given extension."""
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    return f"output_{random_part}{extension}"

def sum_list(lst: List[int]) -> int:
    """Calculate the sum of a list."""
    return sum(lst)

def average_list(lst: List[int]) -> float:
    """Calculate the average of a list."""
    if not lst:
        return 0.0
    return sum_list(lst) / len(lst)

def max_list(lst: List[int]) -> Optional[int]:
    """Find the maximum value in a list."""
    if not lst:
        return None
    return max(lst)

def min_list(lst: List[int]) -> Optional[int]:
    """Find the minimum value in a list."""
    if not lst:
        return None
    return min(lst)

def square_list(lst: List[int]) -> List[int]:
    """Square each element in the list."""
    return [x * x for x in lst]

def process_numbers(numbers: List[int]) -> List[str]:
    """Process a list of numbers and return results as strings."""
    results = [
        f"Original list: {numbers}",
        f"Sum: {sum_list(numbers)}",
        f"Average: {average_list(numbers):.2f}",
        f"Maximum: {max_list(numbers) if max_list(numbers) is not None else 'No values'}",
        f"Minimum: {min_list(numbers) if min_list(numbers) is not None else 'No values'}",
        f"Squared values: {square_list(numbers)}"
    ]
    return results

# Generate random filename
random_filename = generate_random_filename(".txt")

# Process numbers and collect results
sample_numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
results1 = process_numbers(sample_numbers)

another_list = [15, 23, 8, 42, 7, 31]
results2 = process_numbers(another_list)

# Combine all results
all_results = '\n'.join(results1 + ["", "--- Processing another list ---"] + results2)

# Write results to file with random name
with open(random_filename, 'w') as f:
    f.write(all_results)

print(f"Results saved to file: {random_filename}")
print(f"\nResults:\n{all_results}")

# Also save the original F# code to a file
fsharp_code = '''// F# program to process a list of numbers
open System

// Function to calculate the sum of a list
let sumList lst = List.sum lst

// Function to calculate the average of a list
let averageList lst = 
    match lst with
    | [] -> 0.0
    | _ -> (float (sumList lst)) / (float (List.length lst))

// Function to find the maximum value in a list
let maxList lst = 
    match lst with
    | [] -> None
    | _ -> Some (List.max lst)

// Function to find the minimum value in a list
let minList lst = 
    match lst with
    | [] -> None
    | _ -> Some (List.min lst)

// Function to square each element in the list
let squareList lst = List.map (fun x -> x * x) lst

// Main processing function
let processNumbers numbers =
    printfn "Original list: %A" numbers
    printfn "Sum: %d" (sumList numbers)
    printfn "Average: %.2f" (averageList numbers)
    
    match maxList numbers with
    | Some maxVal -> printfn "Maximum: %d" maxVal
    | None -> printfn "Maximum: No values"
    
    match minList numbers with
    | Some minVal -> printfn "Minimum: %d" minVal
    | None -> printfn "Minimum: No values"
    
    printfn "Squared values: %A" (squareList numbers)

// Example usage
let sampleNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
processNumbers sampleNumbers

// Process another example
let anotherList = [15; 23; 8; 42; 7; 31]
printfn "\\n--- Processing another list ---"
processNumbers anotherList'''

# Save the F# code to a file with a random name as well
fsharp_random_filename = generate_random_filename(".fsx")
with open(fsharp_random_filename, 'w') as f:
    f.write(fsharp_code)

print(f"\nF# source code saved to: {fsharp_random_filename}")