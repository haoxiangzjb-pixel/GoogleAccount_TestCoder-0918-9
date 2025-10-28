#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    std::ostringstream oss;
    oss << "random_file_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_swapped_to_file(T& a, T& b, const std::string& description = "") {
    // 先交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        if (!description.empty()) {
            file << "Description: " << description << std::endl;
        }
        file << "After swap:" << std::endl;
        file << "Value 1: " << a << std::endl;
        file << "Value 2: " << b << std::endl;
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 演示函数
int main() {
    // 测试整数
    int int_a = 10, int_b = 20;
    std::cout << "Before swap (integers): a=" << int_a << ", b=" << int_b << std::endl;
    save_swapped_to_file(int_a, int_b, "Integer swap example");
    std::cout << "After swap function (integers): a=" << int_a << ", b=" << int_b << std::endl << std::endl;

    // 测试浮点数
    double double_a = 3.14, double_b = 2.71;
    std::cout << "Before swap (doubles): a=" << double_a << ", b=" << double_b << std::endl;
    save_swapped_to_file(double_a, double_b, "Double swap example");
    std::cout << "After swap function (doubles): a=" << double_a << ", b=" << double_b << std::endl << std::endl;

    // 测试字符串
    std::string str_a = "Hello", str_b = "World";
    std::cout << "Before swap (strings): a=" << str_a << ", b=" << str_b << std::endl;
    save_swapped_to_file(str_a, str_b, "String swap example");
    std::cout << "After swap function (strings): a=" << str_a << ", b=" << str_b << std::endl;

    return 0;
}