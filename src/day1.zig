const std = @import("std");
const AutoHashMap = std.AutoHashMap(u32, u32);

pub fn prob1(io: std.Io, arena: std.mem.Allocator) !void {
    _ = arena;
    const handle = try std.Io.Dir.cwd().openFile(io, "day1.txt", .{ .allow_directory = false, .mode = .read_only });
    defer handle.close(io);

    var file_buffer: [1024]u8 = undefined;
    var file_reader = handle.reader(io, &file_buffer);
    const reader = &file_reader.interface;

    var num_table: [1000]u32 = @splat(0);

    while (reader.takeDelimiter('\n')) |res| if (res) |line| {
        const int_val: u32 = try std.fmt.parseUnsigned(u32, std.mem.trim(u8, line, "\r"), 10);
        num_table[int_val] += 1;
    } else break else |err| switch (err) {
        error.ReadFailed => {
            return;
        },
        error.StreamTooLong => {
            return;
        },
    }

    var max_3: [3]u32 = @splat(0);
    var max_3_indices: [3]usize = @splat(0);

    for (num_table, 0..) |num, i| {
        if (num >= max_3[0]) {
            max_3[2] = max_3[1];
            max_3[1] = max_3[0];
            max_3[0] = num;
            max_3_indices[2] = max_3_indices[1];
            max_3_indices[1] = max_3_indices[0];
            max_3_indices[0] = i;
        } else if (num >= max_3[1]) {
            max_3[2] = max_3[1];
            max_3[1] = num;

            max_3_indices[2] = max_3_indices[1];
            max_3_indices[1] = i;
        } else if (num >= max_3[2]) {
            max_3[2] = num;
            max_3_indices[2] = i;
        }
    }

    const max_vec: @Vector(3, usize) = max_3_indices;
    const mul_combined = @reduce(.Mul, max_vec);
    std.log.info("Final answer d1q1: {d}", .{mul_combined});
}

pub fn prob2(io: std.Io, arena: std.mem.Allocator) !void {
    _ = arena;
    const handle = try std.Io.Dir.cwd().openFile(io, "day1.txt", .{ .allow_directory = false, .mode = .read_only });
    defer handle.close(io);

    var file_buffer: [1024]u8 = undefined;
    var file_reader = handle.reader(io, &file_buffer);
    const reader = &file_reader.interface;

    var num_table: [1000]u32 = @splat(0);

    while (reader.takeDelimiter('\n')) |res| if (res) |line| {
        const int_val: u32 = try std.fmt.parseUnsigned(u32, std.mem.trim(u8, line, "\r"), 10);
        num_table[int_val] += 1;
    } else break else |err| switch (err) {
        error.ReadFailed => {
            return;
        },
        error.StreamTooLong => {
            return;
        },
    }

    var min_3: [3]u32 = @splat(std.math.maxInt(u32));
    var min_3_indices: [3]usize = @splat(0);

    for (num_table, 0..) |num, i| {
        if (num == 0) {
            continue;
        }
        if (num <= min_3[0]) {
            min_3[2] = min_3[1];
            min_3[1] = min_3[0];
            min_3[0] = num;
            min_3_indices[2] = min_3_indices[1];
            min_3_indices[1] = min_3_indices[0];
            min_3_indices[0] = i;
        } else if (num <= min_3[1]) {
            min_3[2] = min_3[1];
            min_3[1] = num;

            min_3_indices[2] = min_3_indices[1];
            min_3_indices[1] = i;
        } else if (num <= min_3[2]) {
            min_3[2] = num;
            min_3_indices[2] = i;
        }
    }

    const min_vec: @Vector(3, usize) = min_3_indices;
    const mul_combined = @reduce(.Mul, min_vec);
    std.log.info("Final answer d1q2: {d}", .{mul_combined});
}
