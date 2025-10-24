const { filterEvenNumbersAndSave } = require('./filterEvenNumbers');

console.log('=== JavaScript偶数过滤函数示例 ===\n');

// 示例1: 基本用法
console.log('示例1: 基本用法');
const numbers1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const file1 = filterEvenNumbersAndSave(numbers1);
console.log(`生成的文件: ${file1}\n`);

// 示例2: 包含负数的数组
console.log('示例2: 包含负数的数组');
const numbers2 = [-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5];
const file2 = filterEvenNumbersAndSave(numbers2);
console.log(`生成的文件: ${file2}\n`);

// 示例3: 只有奇数的数组
console.log('示例3: 只有奇数的数组');
const numbers3 = [1, 3, 5, 7, 9];
const file3 = filterEvenNumbersAndSave(numbers3);
console.log(`生成的文件: ${file3}\n`);

// 示例4: 只有偶数的数组
console.log('示例4: 只有偶数的数组');
const numbers4 = [2, 4, 6, 8, 10];
const file4 = filterEvenNumbersAndSave(numbers4);
console.log(`生成的文件: ${file4}\n`);

// 示例5: 空数组
console.log('示例5: 空数组');
const numbers5 = [];
const file5 = filterEvenNumbersAndSave(numbers5);
console.log(`生成的文件: ${file5}\n`);

console.log('所有示例执行完成！');