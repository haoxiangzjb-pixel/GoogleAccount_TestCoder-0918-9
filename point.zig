const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    print("Point coordinates: x = {}, y = {}\n", .{ point.x, point.y });
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var rand = prng.random();
    
    var filename: [16]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    
    for (&filename) |*char| {
        char.* = alphabet[rand.uintAtMost(usize, alphabet.len - 1)];
    }
    
    // Добавляем расширение .txt
    const filename_with_ext = try std.fmt.allocPrint(std.heap.page_allocator, "{}.txt", .{std.mem.span(&filename)});
    defer std.heap.page_allocator.free(filename_with_ext);
    
    // Сохраняем информацию о точке в файл
    const file = try std.fs.cwd().createFile(filename_with_ext, .{});
    defer file.close();
    
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "Point coordinates: x = {}, y = {}\n", .{ point.x, point.y }));
    
    print("Point data saved to file: {s}\n", .{filename_with_ext});
}