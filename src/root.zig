//! By convention, root.zig is the root source file when making a package.
const std = @import("std");
const Io = std.Io;
const day1 = @import("day1.zig");

pub fn run(io: std.Io, arena: std.mem.Allocator) !void {
    try day1.prob1(io, arena);
    try day1.prob2(io, arena);
}
