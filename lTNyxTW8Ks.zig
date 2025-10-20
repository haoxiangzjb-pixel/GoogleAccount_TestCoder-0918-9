// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Функция для сохранения точки в файл
    const std = @import("std");
    var file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем координаты точки в файл
    try file.writer().print("Point coordinates:\nx: {d:.2}\ny: {d:.2}\n", .{ point.x, point.y });
}

    // Создаем точку
    const myPoint = Point{ .x = 5.7, .y = 8.3 };
    
    // Генерируем случайное имя файла
    const outputFilename = "point_output_" ++ "8BN0R9gG" ++ ".txt";
    
    // Сохраняем точку в файл
    try savePointToFile(myPoint, outputFilename);
    
    const std = @import("std");
    std.debug.print("Point saved to file: {s}\n", .{outputFilename});
}
