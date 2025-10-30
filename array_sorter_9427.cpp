#include <iostream>
#include <vector>
#include <algorithm>

// Function to sort an array in ascending order
void sortArray(std::vector<int>& arr) {
    std::sort(arr.begin(), arr.end());
}

// Function to print the array
void printArray(const std::vector<int>& arr) {
    for (size_t i = 0; i < arr.size(); ++i) {
        std::cout << arr[i];
        if (i < arr.size() - 1) {
            std::cout << " ";
        }
    }
    std::cout << std::endl;
}

int main() {
    // Example array
    std::vector<int> numbers = {64, 34, 25, 12, 22, 11, 90, 5};
    
    std::cout << "Original array: ";
    printArray(numbers);
    
    // Sort the array
    sortArray(numbers);
    
    std::cout << "Sorted array in ascending order: ";
    printArray(numbers);
    
    // Allow user to input their own array
    std::cout << "\nEnter the number of elements in your array: ";
    int n;
    std::cin >> n;
    
    std::vector<int> userArray(n);
    std::cout << "Enter " << n << " integers: ";
    for (int i = 0; i < n; i++) {
        std::cin >> userArray[i];
    }
    
    std::cout << "Your original array: ";
    printArray(userArray);
    
    sortArray(userArray);
    
    std::cout << "Your sorted array: ";
    printArray(userArray);
    
    return 0;
}