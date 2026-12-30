const std = @import("std");
// const math = std.math;

pub const ChessboardError = error{
    IndexOutOfBounds,
};

pub fn square(index: usize) ChessboardError!u64 {
    if (index < 1 or index > 64) return error.IndexOutOfBounds;
    const board: u64 = 1;
    const sq: u6 = @intCast(index - 1);
    return board << sq;
}

pub fn total() u64 {
    return  (1 << 64) - 1; 
}
