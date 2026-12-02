const std = @import("std");
const Io = std.Io;

const advent2026 = @import("advent2026");

pub fn main(init: std.process.Init) !void {
    // This is appropriate for anything that lives as long as the process.
    const arena: std.mem.Allocator = init.arena.allocator();

    // In order to do I/O operations need an `Io` instance.
    const io = init.io;

    try advent2026.run(io, arena);
}
