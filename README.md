# 偶数过滤器

这个JavaScript函数用于过滤数组中的偶数，并将结果保存到一个随机命名的文件中。

## 功能特性

- 过滤输入数组中的所有偶数
- 生成包含原始数组、偶数数组和偶数计数的JSON文件
- 使用时间戳和随机数生成唯一的文件名
- 提供详细的控制台输出

## 函数说明

```javascript
/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} outputDir - 输出目录，默认为当前目录
 * @returns {string} - 生成的文件路径
 */
function filterEvenNumbersAndSave(array, outputDir = './')
```

## 使用示例

```javascript
const { filterEvenNumbersAndSave } = require('./evenNumberFilter');

// 示例 1
const testArray1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const savedFilePath = filterEvenNumbersAndSave(testArray1);
// 输出: [2, 4, 6, 8, 10, 12]

// 示例 2
const testArray2 = [15, 22, 33, 44, 55, 66, 77, 88];
filterEvenNumbersAndSave(testArray2, '/workspace/output');
// 输出: [22, 44, 66, 88]
```

## 生成的文件内容格式

生成的JSON文件包含以下结构：

```json
{
  "originalArray": [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
  "evenNumbers": [2, 4, 6, 8, 10, 12],
  "count": 6
}
```

## 文件命名

生成的文件使用以下格式命名：
`even_numbers_[时间戳]_[随机数].json`

例如：`even_numbers_1760549117204_7151.json`