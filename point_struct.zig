const std = @import("std");
const print = std.debug.print;

// Определяем структуру точки
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Открываем файл с случайным именем
    const random_name = "point_data_12345.zig";
    var file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll("Point coordinates:\n");
    try file.print("x: {d}\n", .{point.x});
    try file.print("y: {d}\n", .{point.y});
    
    print("Point data saved to {s}\n", .{random_name});
}