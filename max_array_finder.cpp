#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <fstream>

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

// Генерирует случайное имя файла
std::string generateRandomFileName() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    std::string filename = "random_";
    for (int i = 0; i < 10; ++i) { // 10 случайных символов
        filename += charset[dis(gen)];
    }
    filename += ".cpp";
    
    return filename;
}

int main() {
    // Пример массива
    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8, 4, 6};
    
    try {
        int maxNumber = findMax(numbers);
        std::cout << "Максимальное число в массиве: " << maxNumber << std::endl;
        
        // Генерируем случайное имя файла
        std::string randomFileName = generateRandomFileName();
        
        // Создаем файл с программой нахождения максимального числа
        std::ofstream outFile(randomFileName);
        outFile << "#include <iostream>" << std::endl;
        outFile << "#include <vector>" << std::endl;
        outFile << "#include <algorithm>" << std::endl;
        outFile << std::endl;
        outFile << "int findMax(const std::vector<int>& arr) {" << std::endl;
        outFile << "    if (arr.empty()) {" << std::endl;
        outFile << "        throw std::runtime_error(\"Array is empty\");" << std::endl;
        outFile << "    }" << std::endl;
        outFile << "    " << std::endl;
        outFile << "    int maxVal = arr[0];" << std::endl;
        outFile << "    for (size_t i = 1; i < arr.size(); ++i) {" << std::endl;
        outFile << "        if (arr[i] > maxVal) {" << std::endl;
        outFile << "            maxVal = arr[i];" << std::endl;
        outFile << "        }" << std::endl;
        outFile << "    }" << std::endl;
        outFile << "    return maxVal;" << std::endl;
        outFile << "}" << std::endl;
        outFile << std::endl;
        outFile << "int main() {" << std::endl;
        outFile << "    // Пример массива" << std::endl;
        outFile << "    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8, 4, 6};" << std::endl;
        outFile << std::endl;
        outFile << "    try {" << std::endl;
        outFile << "        int maxNumber = findMax(numbers);" << std::endl;
        outFile << "        std::cout << \"Максимальное число в массиве: \" << maxNumber << std::endl;" << std::endl;
        outFile << "    } catch (const std::exception& e) {" << std::endl;
        outFile << "        std::cerr << \"Ошибка: \" << e.what() << std::endl;" << std::endl;
        outFile << "        return 1;" << std::endl;
        outFile << "    }" << std::endl;
        outFile << std::endl;
        outFile << "    return 0;" << std::endl;
        outFile << "}" << std::endl;
        outFile.close();
        
        std::cout << "Программа сохранена в файл: " << randomFileName << std::endl;
        
    } catch (const std::exception& e) {
        std::cerr << "Ошибка: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}