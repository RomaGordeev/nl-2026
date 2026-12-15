// 15_sets.zig — множества: HashMap(K, void), EnumSet, StaticBitSet
// Запуск: zig test 15_sets.zig   /   zig run 15_sets.zig
//
// Целевая версия примера: Zig 0.17.0.
// Пустые множества: EnumSet.init(.{}) и StaticBitSet.empty.
const std = @import("std");

fn demo(allocator: std.mem.Allocator) !void {
    // Слайд 34: множество через HashMap(K, void).
    var set = std.AutoHashMap(u32, void)
        .init(allocator);
    defer set.deinit();

    try set.put(7, {});
    try set.put(7, {});
    try set.put(9, {});
    try std.testing.expectEqual(
        @as(u32, 2), set.count());
    _ = set.remove(7);

    std.debug.print("set.count={d}\n", .{set.count()});

    // Слайд 35: EnumSet и битовые множества.
    const Color = enum { red, green, blue };
    var colors = std.EnumSet(Color).init(.{});
    try std.testing.expect(!colors.contains(.red));
    try std.testing.expect(!colors.contains(.green));
    try std.testing.expect(!colors.contains(.blue));
    colors.insert(.red);
    colors.insert(.blue);
    try std.testing.expect(colors.contains(.red));
    try std.testing.expect(colors.contains(.blue));
    try std.testing.expect(!colors.contains(.green));

    var bits: std.StaticBitSet(64) = .empty;
    try std.testing.expectEqual(@as(usize, 0), bits.count());
    bits.set(5);
    try std.testing.expect(bits.isSet(5));
    try std.testing.expectEqual(@as(usize, 1), bits.count());

    std.debug.print("contains(red)={}, isSet(5)={}\n",
        .{ colors.contains(.red), bits.isSet(5) });
}

pub fn main() !void {
    try demo(std.heap.page_allocator);
}

test "множества: §34 и §35 конспекта" {
    try demo(std.testing.allocator);
}
