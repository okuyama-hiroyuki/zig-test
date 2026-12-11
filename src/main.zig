const std = @import("std");
const comath = @import("comath");

pub fn main() void {
    const ctx = comath.ctx.simple.context({});

    const a: i32 = 2;
    const b: i32 = 3;
    const c: i32 = 4;

    const x = comath.eval("(a + b) * c", ctx, .{ .a = a, .b = b, .c = c }) catch |err| switch (err) {};
    std.debug.print("{d}\n", .{x}); // 20
}