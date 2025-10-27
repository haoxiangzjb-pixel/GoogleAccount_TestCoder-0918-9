# 偶数过滤器

这个JavaScript函数可以过滤数组中的偶数，并将结果保存到一个随机命名的JSON文件中。

## 功能特点

- 过滤数组中的偶数
- 生成随机文件名以避免冲突
- 将结果保存为格式化的JSON文件
- 提供错误处理和验证

## 使用方法

```javascript
const { filterEvenNumbers } = require('./filterEvenNumbers.js');

// 示例用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const fileName = filterEvenNumbers(numbers); // 会生成类似 even_numbers_123456.json 的文件
```

## 函数参数

- `array` (Array): 包含数字的数组
- `directory` (String, 可选): 保存文件的目录，默认为 '/workspace'

## 返回值

- 返回生成的文件名（字符串）

## 示例

输入: `[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]`
输出文件内容: `[2, 4, 6, 8, 10]`