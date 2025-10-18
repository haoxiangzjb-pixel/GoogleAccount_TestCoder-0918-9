function sum(a, b) {
    return a + b;
}

// Экспортируем функцию для возможности использования в других файлах
if (typeof module !== 'undefined' && module.exports) {
    module.exports = sum;
}