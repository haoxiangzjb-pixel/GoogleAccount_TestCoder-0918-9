#include <iostream>
#include <utility>

// 模板函数：交换两个变量的值
template <typename T>
void swapValues(T& a, T& b) {
    T temp = std::move(a);
    a = std::move(b);
    b = std::move(temp);
}

int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    swapValues(x, y);
    std::cout << "After swap:  x = " << x << ", y = " << y << std::endl;

    // 测试浮点数
    double a = 3.14, b = 2.71;
    std::cout << "\nBefore swap: a = " << a << ", b = " << b << std::endl;
    swapValues(a, b);
    std::cout << "After swap:  a = " << a << ", b = " << b << std::endl;

    // 测试字符串
    std::string s1 = "Hello", s2 = "World";
    std::cout << "\nBefore swap: s1 = " << s1 << ", s2 = " << s2 << std::endl;
    swapValues(s1, s2);
    std::cout << "After swap:  s1 = " << s1 << ", s2 = " << s2 << std::endl;

    return 0;
}
