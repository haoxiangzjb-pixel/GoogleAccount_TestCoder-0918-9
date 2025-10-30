// JavaScript函数：过滤数组中的偶数
function filterEvenNumbers(arr) {
    // 检查输入是否为数组
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是一个数组');
    }
    
    // 过滤偶数
    const evenNumbers = arr.filter(num => {
        // 检查元素是否为数字
        if (typeof num !== 'number' || !Number.isInteger(num)) {
            console.warn(`${num} 不是整数，已跳过`);
            return false;
        }
        return num % 2 === 0;
    });
    
    return evenNumbers;
}

// 生成随机文件名
function generateRandomFileName(extension = '.txt') {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + extension;
}

// 将偶数数组保存到随机命名的文件中
function saveEvenNumbersToFile(arr, outputDir = './') {
    const evenNumbers = filterEvenNumbers(arr);
    const fileName = generateRandomFileName('.json'); // 使用.json扩展名以更好地保存数组
    const filePath = outputDir + fileName;
    
    // 将数组转换为JSON字符串
    const dataToSave = JSON.stringify(evenNumbers, null, 2);
    
    // 使用Node.js的文件系统模块保存文件
    const fs = require('fs');
    
    try {
        fs.writeFileSync(filePath, dataToSave);
        console.log(`偶数数组已保存到文件: ${filePath}`);
        return filePath;
    } catch (error) {
        console.error('保存文件时出错:', error);
        throw error;
    }
}

// 示例使用
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('原始数组:', sampleArray);

const evenNumbers = filterEvenNumbers(sampleArray);
console.log('过滤出的偶数:', evenNumbers);

// 保存到随机命名的文件
const savedFilePath = saveEvenNumbersToFile(sampleArray);
console.log('文件已保存至:', savedFilePath);

// 导出函数以便在其他地方使用
module.exports = { filterEvenNumbers, saveEvenNumbersToFile, generateRandomFileName };