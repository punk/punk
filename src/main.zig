const std = @import("std");
const bencode = @import("bencode");

pub fn main(init: std.process.Init) !void {
    _ = init;
    std.debug.print("{d}\n", .{bencode.add(1, 2)});
}
