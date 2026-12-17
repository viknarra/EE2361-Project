const std = @import("std");
const Translator = @import("translate_c").Translator;

pub fn build(b: *std.Build) void {
    // -----------------------------------------------
    // Local Build for Debuging Purposes
    // -----------------------------------------------
    const local_target = b.standardTargetOptions(.{});

    // -----------------------------------------------
    // Build for Control Station Client
    // -----------------------------------------------

    const control_satation_optimization: std.builtin.OptimizeMode = .Debug;

    const input_headers_c = b.addTranslateC(.{
        .root_source_file = b.path("input_headers.h"),
        .target = local_target,
        .optimize = control_satation_optimization,
    });

    const client_build = b.addExecutable(.{
        .name = "client",
        .root_module = b.createModule(.{
            .root_source_file = b.path("Client.zig"),
            .target = local_target,
            .optimize = control_satation_optimization,
            .imports = &.{
                .{ .name = "input_headers", .module = input_headers_c.createModule() },
            },
            .link_libc = true,
        }),
        // overide becuase zig's system does not support bleading edge gcc
        .use_lld = true,
        .use_llvm = true,
    });

    const client_install = b.addInstallArtifact(client_build, .{});
    const client_build_step = b.step("client", "Just Compile Control Station Client");
    client_build_step.dependOn(&client_install.step);
}
