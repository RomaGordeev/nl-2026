const std = @import("std");

// Counter — структура с состоянием value и методом next.
// Вместо capturing closure контекст хранится в полях структуры и передаётся
// явно через self: *Counter. counter.next() эквивалентно Counter.next(&counter).
// Метод не захватывает локальные переменные внешней функции.
const Counter = struct {
    value: i32,

    fn next(self: *Counter) i32 {
        self.value += 1;
        return self.value;
    }
};

pub fn main() void {
    var counter = Counter{ .value = 0 };

    std.debug.print("{d}\n", .{counter.next()});
    std.debug.print("{d}\n", .{counter.next()});
    std.debug.print("{d}\n", .{counter.next()});
}
