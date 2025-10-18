#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    // 使用当前时间作为种子
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 generator(seed);
    
    // 生成随机数
    std::uniform_int_distribution<int> distribution(100000, 999999);
    int randomNum = distribution(generator);
    
    return "swap_result_" + std::to_string(randomNum) + extension;
}

// 将交换结果保存到随机命名的文件中
template<typename T>
void saveSwapResult(T& a, T& b, const std::string& description = "") {
    // 交换前先保存原始值
    T originalA = a;
    T originalB = b;
    
    // 执行交换
    swap(a, b);
    
    // 生成随机文件名
    std::string fileName = generateRandomFileName(".txt");
    
    // 创建并写入文件
    std::ofstream file(fileName);
    if (file.is_open()) {
        file << "Swap Result\n";
        file << "============\n";
        if (!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "Before swap: a = " << originalA << ", b = " << originalB << "\n";
        file << "After swap:  a = " << a << ", b = " << b << "\n";
        file.close();
        
        std::cout << "Swap result saved to file: " << fileName << std::endl;
    } else {
        std::cerr << "Unable to create file: " << fileName << std::endl;
    }
}

// 示例用法
int main() {
    // 测试整数交换
    int x = 10, y = 20;
    std::cout << "Original values: x = " << x << ", y = " << y << std::endl;
    saveSwapResult(x, y, "Integer swap example");
    std::cout << "After swap in function: x = " << x << ", y = " << y << std::endl;
    
    std::cout << std::endl;
    
    // 测试浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "Original values: a = " << a << ", b = " << b << std::endl;
    saveSwapResult(a, b, "Double swap example");
    std::cout << "After swap in function: a = " << a << ", b = " << b << std::endl;
    
    std::cout << std::endl;
    
    // 测试字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Original values: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    saveSwapResult(str1, str2, "String swap example");
    std::cout << "After swap in function: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}