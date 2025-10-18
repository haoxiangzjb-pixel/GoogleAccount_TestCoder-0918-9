const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

pub const Point = struct {
    x: f64,
    y: f64,
    
    pub fn init(x_val: f64, y_val: f64) Point {
        return Point{ .x = x_val, .y = y_val };
    }
    
    pub fn toString(self: Point, allocator: std.mem.Allocator) ![]u8 {
        return try std.fmt.allocPrint(allocator, "Point({d}, {d})", .{ self.x, self.y });
    }
};

pub fn main() !void {
    const allocator = std.heap.page_allocator;
    
    // Создаем экземпляр структуры Point
    const point = Point.init(3.5, 7.2);
    
    // Генерируем случайное имя файла
    var buf: [16]u8 = undefined;
    _ = try std.fmt.bufPrint(&buf, "point_{}.txt", .{std.time.milliTimestamp()});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(buf[0..], .{});
    defer file.close();
    
    // Сохраняем информацию о точке в файл
    const point_info = try point.toString(allocator);
    defer allocator.free(point_info);
    
    try file.writeAll(point_info);
    
    print("Информация о точке сохранена в файл: {s}\n", .{buf[0..]});
}