# JavaScript偶数过滤器

这个项目包含一个JavaScript函数，用于过滤数组中的偶数并将结果保存到随机命名的文件中。

## 功能

- 过滤输入数组中的所有偶数
- 将过滤后的偶数保存到JSON格式的文件中
- 文件名使用随机生成的名称，格式为 `even_numbers_[时间戳]_[随机数].json`

## 使用方法

### 直接使用函数

```javascript
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers');

// 示例
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath = filterEvenNumbersAndSave(numbers);
// 输出偶数 [2, 4, 6, 8, 10] 到一个随机命名的JSON文件
```

### 作为独立脚本运行

```bash
node filterEvenNumbers.js
```

## 函数说明

`filterEvenNumbersAndSave(array, outputDir = './')`

- `array`: 要过滤的数字数组
- `outputDir`: 输出目录，默认为当前目录
- 返回值: 生成的文件路径

## 示例

运行示例代码:

```bash
node example_usage.js
```

这将展示函数在各种情况下的使用示例，包括:
- 基本用法
- 包含负数的数组
- 只有奇数的数组
- 只有偶数的数组
- 空数组