// Структура для хранения информации о точке
const Point = struct {
    x: f32 = 0.0,
    y: f32 = 0.0,

    // Метод для создания новой точки
    pub fn init(x_val: f32, y_val: f32) Point {
        return Point{ .x = x_val, .y = y_val };
    }

    // Метод для получения расстояния от начала координат
    pub fn distance_from_origin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
};

// Функция для сохранения точки в файл
pub fn savePointToFile(point: Point, filename: []const u8) !void {
    const std = @import("std");
    var file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем координаты точки в файл
    try file.writer().print("Point coordinates:\nx: {d:.2}\ny: {d:.2}\nDistance from origin: {d:.2}\n", .{ 
        point.x, 
        point.y, 
        point.distance_from_origin() 
    });
}

pub fn main() !void {
    // Создаем точку
    const myPoint = Point.init(12.3, 15.7);
    
    // Используем фиксированное, но уникальное имя файла для вывода
    const outputFilename = "point_result_98765.txt";
    
    // Сохраняем точку в файл
    try savePointToFile(myPoint, outputFilename);
    
    const std = @import("std");
    std.debug.print("Point data saved to file: {s}\n", .{outputFilename});
}