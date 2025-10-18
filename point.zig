// Определение структуры точки
const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования структуры
pub fn main() void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Печать информации о точке (в реальном приложении потребуется вывод в файл)
    @import("std").debug.print("Point: x = {}, y = {}\n", .{ point.x, point.y });
}