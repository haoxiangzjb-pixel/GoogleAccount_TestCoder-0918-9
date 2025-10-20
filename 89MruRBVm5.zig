// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Функция для сохранения точки в файл
pub fn savePointToFile(point: Point, filename: []const u8) !void {
    const std = @import("std");
    var file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем координаты точки в файл
    try file.writer().print("Point coordinates:\nx: {d:.2}\ny: {d:.2}\n", .{ point.x, point.y });
}

pub fn main() !void {
    // Создаем точку
    const myPoint = Point{ .x = 5.7, .y = 8.3 };
    
    // Генерируем случайное имя файла
    const outputFilename = "point_output_12345.txt";
    
    // Сохраняем точку в файл
    try savePointToFile(myPoint, outputFilename);
    
    const std = @import("std");
    std.debug.print("Point saved to file: {s}\n", .{outputFilename});
}