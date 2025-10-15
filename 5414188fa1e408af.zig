// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования структуры
pub fn main() void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    // Вывод координат точки
    std.debug.print("Point coordinates: x = {}, y = {}\n", .{ point.x, point.y });
}

// Импортируем модуль std для вывода
const std = @import("std");