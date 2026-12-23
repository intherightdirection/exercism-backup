const std = @import("std");
const mem = std.mem;
const ascii = std.ascii;

pub fn transform(allocator: mem.Allocator, legacy: std.AutoHashMap(i5, []const u8)) mem.Allocator.Error!std.AutoHashMap(u8, i5) {
    var new_map = std.AutoHashMap(u8, i5).init(allocator);
    errdefer new_map.deinit();
    var iterator = legacy.iterator();

    while (iterator.next()) |pair| {
        for (pair.value_ptr.*) |val| {
            try new_map.put(ascii.toLower(val), pair.key_ptr.*);
        }
    }
    return new_map;
}
