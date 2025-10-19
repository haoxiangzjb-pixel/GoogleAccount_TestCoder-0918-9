const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для отображения точки
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Отображаем информацию о точке
    point.display();
    
    // Создаем генератор случайных чисел
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    const random = prng.random();
    
    // Генерируем случайное имя файла
    var file_name_buffer: [32]u8 = undefined;
    const file_name = try std.fmt.bufPrint(&file_name_buffer, "point_data_{}.dat", .{random.int(u32)});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    print("Point data saved to file: {s}\n", .{file_name});
}