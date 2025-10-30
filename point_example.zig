const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    name: []const u8 = "point",
};

pub fn main() !void {
    // Создаем экземпляр структуры точки
    const my_point = Point{
        .x = 3.14,
        .y = 2.71,
        .name = "origin",
    };

    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(blk: {
        var seed: u64 = undefined;
        try std.posix.clock_gettime(.realtime, &seed);
        break :blk seed;
    });
    var rand = prng.random();
    
    // Создаем имя файла из случайных символов
    var file_name_buffer: [16]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    
    for (&file_name_buffer) |*byte| {
        byte.* = charset[rand.uintAtMost(charset.len - 1)];
    }
    
    // Добавляем расширение .dat
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    const file_name = try std.fmt.allocPrint(allocator, "{s}.dat", .{file_name_buffer[0..]});
    defer allocator.free(file_name);
    
    print("Сохраняем точку в файл: {s}\n", .{file_name});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(try std.json.stringifyAlloc(allocator, my_point, .{}));
    
    print("Точка сохранена: x={d}, y={d}, name={s}\n", .{ my_point.x, my_point.y, my_point.name });
}