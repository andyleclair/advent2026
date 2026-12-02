//! By convention, root.zig is the root source file when making a package.
const std = @import("std");
const Io = std.Io;
const day1 = @import("day1.zig");
const day2 = @import("day2.zig");

pub fn run(io: std.Io, arena: std.mem.Allocator) !void {
    //try day1.prob1(io, arena);
    //try day1.prob2(io, arena);
    _ = io;
    day2.prob1();
    day2.prob2(arena);
}

test "all" {
    std.testing.refAllDecls(@This());
}
