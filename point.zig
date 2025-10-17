// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вычисления расстояния до начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Метод для вывода координат точки
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

const std = @import("std");

pub fn main() void {
    // Создаем экземпляр точки
    const point = Point{
        .x = 3.0,
        .y = 4.0,
    };
    
    // Выводим информацию о точке
    point.print();
    std.debug.print("Distance from origin: {d}\n", .{point.distanceFromOrigin()});
}