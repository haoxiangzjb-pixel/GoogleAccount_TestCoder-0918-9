/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 返回只包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

/**
 * 将过滤后的偶数数组保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} [prefix='filtered_evens'] - 文件名前缀
 * @returns {string} - 返回生成的文件名
 */
function saveEvenNumbersToFile(arr, prefix = 'filtered_evens') {
    const evenNumbers = filterEvenNumbers(arr);
    
    // 生成随机文件名
    const randomId = Math.random().toString(36).substring(2, 10);
    const fileName = `${prefix}_${randomId}.json`;
    
    // 将偶数数组转换为JSON字符串
    const fileContent = JSON.stringify(evenNumbers, null, 2);
    
    // 使用Node.js的fs模块写入文件
    const fs = require('fs');
    fs.writeFileSync(fileName, fileContent);
    
    console.log(`偶数数组已保存到文件: ${fileName}`);
    console.log('偶数数组内容:', evenNumbers);
    
    return fileName;
}

// 示例使用
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('原始数组:', sampleArray);

const evenNumbers = filterEvenNumbers(sampleArray);
console.log('过滤后的偶数:', evenNumbers);

// 保存到随机命名的文件
saveEvenNumbersToFile(sampleArray);