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
    std::uniform_int_distribution<> dis(100000, 999999);  // 生成6位随机数
    
    std::ostringstream oss;
    oss << "random_file_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_swapped_values(T& a, T& b, const std::string& prefix = "") {
    // 先交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 如果提供了前缀，则使用前缀
    if (!prefix.empty()) {
        std::random_device rd;
        std::mt19937 gen(rd());
        std::uniform_int_distribution<> dis(100000, 999999);
        std::ostringstream oss;
        oss << prefix << "_" << dis(gen) << ".txt";
        filename = oss.str();
    }
    
    // 写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

// 示例使用
int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    save_swapped_values(x, y, "integers");
    std::cout << "After swap function call - x: " << x << ", y: " << y << std::endl;
    
    std::cout << std::endl;
    
    // 测试字符串
    std::string str1 = "Hello";
    std::string str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    save_swapped_values(str1, str2, "strings");
    std::cout << "After swap function call - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    std::cout << std::endl;
    
    // 测试浮点数
    double d1 = 3.14, d2 = 2.71;
    std::cout << "Before swap - d1: " << d1 << ", d2: " << d2 << std::endl;
    save_swapped_values(d1, d2, "doubles");
    std::cout << "After swap function call - d1: " << d1 << ", d2: " << d2 << std::endl;
    
    return 0;
}