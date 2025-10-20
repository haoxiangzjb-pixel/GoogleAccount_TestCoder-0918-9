// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для создания новой точки
    pub fn init(x_val: f32, y_val: f32) Point {
        return Point{ .x = x_val, .y = y_val };
    }
};

// Функция для сохранения точки в файл
pub fn save_point_to_file(point: Point, filename: []const u8) !void {
    const std = @import("std");
    var file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем координаты точки в файл
    try file.writer().print("x: {d:.2}\ny: {d:.2}\n", .{ point.x, point.y });
}

pub fn main() !void {
    // Создаем точку
    const my_point = Point.init(25.5, 40.8);
    
    // Используем фиксированное имя файла (так как генерация случайного имени в Zig требует более сложного кода)
    const output_filename = "point_data_output.txt";
    
    // Сохраняем точку в файл
    try save_point_to_file(my_point, output_filename);
    
    const std = @import("std");
    std.debug.print("Point data saved to file: {s}\n", .{output_filename});
}