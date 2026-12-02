const std = @import("std");

const input = @embedFile("day2.txt");

const Color = enum(u8) {
    r = 1,
    o = 2,
    y = 3,
    g = 4,
    b = 5,
    v = 6,

    pub fn sortWeight(c: Color) u8 {
        switch (c) {
            .r => return 6,
            .v => return 5,
            .b => return 4,
            .g => return 3,
            .y => return 2,
            .o => return 1,
        }
    }

    pub fn fromByte(b: u8) Color {
        switch (b) {
            'r' => return .r,
            'o' => return .o,
            'y' => return .y,
            'g' => return .g,
            'b' => return .b,
            'v' => return .v,
            else => unreachable,
        }
    }

    pub fn distance(self: Color, next: Color) u8 {
        const self_int: i8 = @as(i8, @intCast(@backingInt(self)));
        const next_int: i8 = @as(i8, @intCast(@backingInt(next)));

        const dist: u8 = @intCast(@mod(next_int - self_int, 6));
        return if (dist == 0) 6 else dist;
    }
};

pub fn prob1() void {
    const dist = walkInput(input);

    std.log.info("Final d2p1: {d}", .{dist});
}

pub fn prob2(arena: std.mem.Allocator) void {
    const dist = rearrangeInput(input, arena);
    std.log.info("Final d2p2: {d}", .{dist});
}

fn walkInput(in: []const u8) usize {
    var step_counter: usize = 0;
    var current_color: Color = .r;

    for (in) |byte| {
        if (byte == '\r' or byte == '\n') return step_counter;
        const next: Color = .fromByte(byte);
        step_counter += current_color.distance(next);
        current_color = next;
    }

    return step_counter;
}

fn rearrangeInput(in: []const u8, alloc: std.mem.Allocator) usize {
    const trimmed = std.mem.trim(u8, in, "\r\n");
    const duped: []u8 = alloc.alloc(u8, trimmed.len) catch @panic("OOM");
    defer alloc.free(duped);

    @memcpy(duped, trimmed);

    const SortContext = struct {};
    const ctx: SortContext = .{};

    std.sort.block(u8, duped, ctx, struct {
        pub fn lessThan(context: SortContext, a: u8, b: u8) bool {
            _ = context;
            const c_a: Color = .fromByte(a);
            const c_b: Color = .fromByte(b);
            return c_a.sortWeight() > c_b.sortWeight();
        }
    }.lessThan);

    return walkInput(duped);
}

test "provided 0" {
    const in = "obbvb\r\n";
    const out = walkInput(in);
    try std.testing.expectEqual(16, out);
}

test "provided 1" {
    const in = "roygbv\r\n";
    const out = walkInput(in);
    try std.testing.expectEqual(11, out);
}

test "provided 2" {
    const in = "vbgyor\r\n";
    const out = walkInput(in);
    try std.testing.expectEqual(30, out);
}

test "provided 3" {
    const in = "vvvvvv\r\n";
    const out = walkInput(in);
    try std.testing.expectEqual(35, out);
}

test "p2 provided 0" {
    const in = "vrvbvg\r\n";
    const out = rearrangeInput(in, std.testing.allocator);
    try std.testing.expectEqual(33, out);
}

test "p2 provided 1" {
    const in = "groovyyoyo\r\n";
    const out = rearrangeInput(in, std.testing.allocator);
    try std.testing.expectEqual(55, out);
}

test "p2 provided 2" {
    const in = "roygbvroygbvroygbv\r\n";
    const out = rearrangeInput(in, std.testing.allocator);
    try std.testing.expectEqual(103, out);
}
