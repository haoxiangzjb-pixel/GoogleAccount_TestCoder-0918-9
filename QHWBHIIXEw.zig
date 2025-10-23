const std = @import("std");
const Point = @import("point.zig").Point;

pub fn main() void {
    var point = Point{ .x = 10.5, .y = 20.3 };
    std.debug.print("Point coordinates: x={}, y={}\n", .{ point.x, point.y });
    
    // Save point to a file
    var file = std.fs.cwd().createFile("point_output.zig", .{}) catch unreachable;
    defer file.close();
    
    file.writeAll("const Point = struct { x: f32, y: f32 };\n") catch unreachable;
    file.writeAll(&comptime std.fmt.comptimePrint("const point = Point{{ .x = {}, .y = {} }};", .{ point.x, point.y })) catch unreachable;
}