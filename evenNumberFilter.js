const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} outputDir - 输出目录，默认为当前目录
 * @returns {string} - 生成的文件路径
 */
function filterEvenNumbersAndSave(array, outputDir = './') {
  // 验证输入参数
  if (!Array.isArray(array)) {
    throw new Error('第一个参数必须是数组');
  }

  // 过滤偶数
  const evenNumbers = array.filter(num => typeof num === 'number' && num % 2 === 0);

  // 生成随机文件名
  const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
  const filePath = path.join(outputDir, randomFileName);

  // 将偶数数组转换为JSON并保存到文件
  const dataToSave = {
    originalArray: array,
    evenNumbers: evenNumbers,
    count: evenNumbers.length
  };

  fs.writeFileSync(filePath, JSON.stringify(dataToSave, null, 2));

  console.log(`偶数过滤完成，结果已保存到: ${filePath}`);
  console.log(`原始数组: [${array.join(', ')}]`);
  console.log(`偶数数组: [${evenNumbers.join(', ')}]`);
  console.log(`偶数个数: ${evenNumbers.length}`);

  return filePath;
}

// 示例用法
console.log("=== 示例 1 ===");
const testArray1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
filterEvenNumbersAndSave(testArray1);

console.log("\n=== 示例 2 ===");
const testArray2 = [15, 22, 33, 44, 55, 66, 77, 88];
filterEvenNumbersAndSave(testArray2);

console.log("\n=== 示例 3 ===");
const testArray3 = [1, 3, 5, 7, 9]; // 全是奇数
filterEvenNumbersAndSave(testArray3);

console.log("\n=== 示例 4 ===");
const testArray4 = [2, 4, 6, 8, 10]; // 全是偶数
filterEvenNumbersAndSave(testArray4);

module.exports = { filterEvenNumbersAndSave };