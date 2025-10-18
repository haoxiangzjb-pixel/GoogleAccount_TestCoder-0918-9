#include <iostream>
#include <vector>
#include <algorithm>

int findMax(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty");
    }
    
    int maxVal = arr[0];
    for (size_t i = 1; i < arr.size(); ++i) {
        if (arr[i] > maxVal) {
            maxVal = arr[i];
        }
    }
    return maxVal;
}

int main() {
    // Пример массива
    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8, 4, 6};

    try {
        int maxNumber = findMax(numbers);
        std::cout << "Максимальное число в массиве: " << maxNumber << std::endl;
    } catch (const std::exception& e) {
        std::cerr << "Ошибка: " << e.what() << std::endl;
        return 1;
    }

    return 0;
}
