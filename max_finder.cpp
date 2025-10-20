#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

// Function to generate a random filename
std::string generateRandomFilename() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string filename = "max_result_";
    
    // Use time as seed for random number generator
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    // Generate a random string of 8 characters
    for (int i = 0; i < 8; i++) {
        filename += charset[dis(gen)];
    }
    
    filename += ".txt";  // Add file extension
    return filename;
}

// Function to find maximum value in an array
int findMax(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty");
    }
    
    int max_val = arr[0];
    for (size_t i = 1; i < arr.size(); i++) {
        if (arr[i] > max_val) {
            max_val = arr[i];
        }
    }
    return max_val;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> numbers = {3, 7, 2, 9, 1, 8, 5, 12, 4};
    
    try {
        // Find the maximum value
        int max_value = findMax(numbers);
        
        // Generate a random filename
        std::string filename = generateRandomFilename();
        
        // Save the maximum value to the file
        std::ofstream file(filename);
        if (!file.is_open()) {
            std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
            return 1;
        }
        
        file << "Maximum value in the array: " << max_value << std::endl;
        
        // Print the numbers in the array as well
        file << "Array elements: ";
        for (size_t i = 0; i < numbers.size(); i++) {
            file << numbers[i];
            if (i < numbers.size() - 1) {
                file << ", ";
            }
        }
        file << std::endl;
        
        file.close();
        
        std::cout << "Maximum value " << max_value << " has been saved to file: " << filename << std::endl;
        
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}