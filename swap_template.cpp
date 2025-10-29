#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, 9);
    
    std::stringstream ss;
    ss << "swap_output_";
    
    // 生成10位随机数字作为文件名
    for(int i = 0; i < 10; ++i) {
        ss << dis(gen);
    }
    ss << extension;
    
    return ss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwappedValuesToFile(T& a, T& b, const std::string& description = "") {
    // 先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFileName(".txt");
    
    // 写入文件
    std::ofstream file(filename);
    if(file.is_open()) {
        if(!description.empty()) {
            file << "Description: " << description << std::endl;
        }
        file << "After swap:" << std::endl;
        file << "First value: " << a << std::endl;
        file << "Second value: " << b << std::endl;
        file.close();
        
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 示例用法
int main() {
    // 测试整数
    int int1 = 10, int2 = 20;
    std::cout << "Before swap - int1: " << int1 << ", int2: " << int2 << std::endl;
    saveSwappedValuesToFile(int1, int2, "Integer swap example");
    std::cout << "After function call - int1: " << int1 << ", int2: " << int2 << std::endl << std::endl;

    // 测试浮点数
    double double1 = 3.14, double2 = 2.71;
    std::cout << "Before swap - double1: " << double1 << ", double2: " << double2 << std::endl;
    saveSwappedValuesToFile(double1, double2, "Double swap example");
    std::cout << "After function call - double1: " << double1 << ", double2: " << double2 << std::endl << std::endl;

    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    saveSwappedValuesToFile(str1, str2, "String swap example");
    std::cout << "After function call - str1: " << str1 << ", str2: " << str2 << std::endl;

    return 0;
}