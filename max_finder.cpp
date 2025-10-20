#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

int main() {
    // Определение массива чисел
    std::vector<int> numbers = {3, 5, 7, 2, 8, 6, 4};

    // Нахождение максимального числа в массиве
    int max_value = *std::max_element(numbers.begin(), numbers.end());

    // Генерация случайного имени файла
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(1000, 9999);
    int random_num = dis(gen);
    std::string filename = "result_" + std::to_string(random_num) + ".txt";

    // Сохранение максимального значения в файл
    std::ofstream file(filename);
    if (file.is_open()) {
        file << max_value << std::endl;
        file.close();
        std::cout << "Максимальное значение " << max_value << " сохранено в файл " << filename << std::endl;
    } else {
        std::cerr << "Не удалось открыть файл для записи." << std::endl;
        return 1;
    }

    return 0;
}