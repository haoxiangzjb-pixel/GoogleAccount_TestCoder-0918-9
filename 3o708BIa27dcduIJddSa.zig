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
    const std = @import("std");
    var file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем координаты точки в файл
    try file.writer().print("x: {d:.2}\ny: {d:.2}\n", .{ point.x, point.y });
}

    // Создаем точку
    const my_point = Point.init(20.2, 30.5);
    
    // Генерируем случайное имя файла для сохранения
    const random_suffix = "bsLEkBBh3I";
    const output_filename = "point_data_" ++ random_suffix ++ ".txt";
    
    // Сохраняем точку в файл
    try save_point_to_file(my_point, output_filename);
    
    const std = @import("std");
    std.debug.print("Point data saved to file: {s}\n", .{output_filename});
}
