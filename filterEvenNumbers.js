/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 返回只包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是一个数组');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number') {
            throw new Error('数组中的元素必须是数字');
        }
        return num % 2 === 0;
    });
}

/**
 * 将过滤后的偶数数组保存到文件
 * @param {number[]} arr - 输入的数字数组
 * @param {string} filename - 要保存的文件名
 */
function saveEvenNumbersToFile(arr, filename) {
    const evenNumbers = filterEvenNumbers(arr);
    const fs = require('fs');
    
    // 将偶数数组转换为JSON字符串
    const data = JSON.stringify(evenNumbers, null, 2);
    
    // 写入文件
    fs.writeFileSync(filename, data);
    console.log(`偶数数组已保存到文件: ${filename}`);
    console.log(`共找到 ${evenNumbers.length} 个偶数:`, evenNumbers);
}

// 生成随机文件名的函数
function generateRandomFileName(extension = '.json') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + extension;
}

// 示例用法
if (require.main === module) {
    // 测试数组
    const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
    
    // 生成随机文件名
    const randomFileName = generateRandomFileName('.json');
    
    // 过滤偶数并保存到随机命名的文件
    saveEvenNumbersToFile(testArray, randomFileName);
}

module.exports = { filterEvenNumbers, saveEvenNumbersToFile, generateRandomFileName };