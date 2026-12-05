const std = @import("std");
const testing = std.testing;
const lua = @import("lua");
const Config = lua.config_mod.Config;

test "test-config.lua loads without errors" {
    var cfg = Config.init(testing.allocator);
    defer cfg.deinit();

    const initialized = lua.init(&cfg);
    if (!initialized) {
        return error.LuaInitFailed;
    }
    defer lua.deinit();

    const loaded = lua.loadFile("resources/test-config.lua");
    try testing.expect(loaded);
}

test "click single table syntax (object form) is parsed" {
    var cfg = Config.init(testing.allocator);
    defer cfg.deinit();

    const initialized = lua.init(&cfg);
    if (!initialized) {
        return error.LuaInitFailed;
    }
    defer lua.deinit();

    const loaded = lua.loadFile("resources/test_click_single.lua");
    try testing.expect(loaded);
    
    // Verify the click action was parsed
    const blocks = cfg.blocks;
    try testing.expect(blocks.items.len == 1);
    const block = blocks.items[0];
    try testing.expect(block.click.? .len == 1);
    try testing.expect(block.click.?[0].button == 4);
    try testing.expect(std.mem.eql(u8, block.click.?[0].command, "echo 'volume up'"));
}

test "click array syntax is still parsed" {
    var cfg = Config.init(testing.allocator);
    defer cfg.deinit();

    const initialized = lua.init(&cfg);
    if (!initialized) {
        return error.LuaInitFailed;
    }
    defer lua.deinit();

    const loaded = lua.loadFile("resources/test_click_array.lua");
    try testing.expect(loaded);
    
    const blocks = cfg.blocks;
    try testing.expect(blocks.items.len == 1);
    const block = blocks.items[0];
    try testing.expect(block.click.? .len == 2);
    try testing.expect(block.click.?[0].button == 1);
    try testing.expect(std.mem.eql(u8, block.click.?[0].command, "echo 'left'"));
    try testing.expect(block.click.?[1].button == 3);
    try testing.expect(std.mem.eql(u8, block.click.?[1].command, "echo 'right'"));
}

test "click string shorthand still works" {
    var cfg = Config.init(testing.allocator);
    defer cfg.deinit();

    const initialized = lua.init(&cfg);
    if (!initialized) {
        return error.LuaInitFailed;
    }
    defer lua.deinit();

    const loaded = lua.loadFile("resources/test_click_string.lua");
    try testing.expect(loaded);
    
    const blocks = cfg.blocks;
    try testing.expect(blocks.items.len == 1);
    const block = blocks.items[0];
    try testing.expect(block.click.? .len == 1);
    try testing.expect(block.click.?[0].button == 1);
    try testing.expect(std.mem.eql(u8, block.click.?[0].command, "echo 'left click'"));
}

test "user's click array syntax with scroll buttons works" {
    var cfg = Config.init(testing.allocator);
    defer cfg.deinit();

    const initialized = lua.init(&cfg);
    if (!initialized) {
        return error.LuaInitFailed;
    }
    defer lua.deinit();

    const loaded = lua.loadFile("resources/test_user_config.lua");
    try testing.expect(loaded);
    
    const blocks = cfg.blocks;
    try testing.expect(blocks.items.len == 1);
    const block = blocks.items[0];
    try testing.expect(block.click.? .len == 2);
    try testing.expect(block.click.?[0].button == 4); // scroll up
    try testing.expect(std.mem.eql(u8, block.click.?[0].command, "volume_step up"));
    try testing.expect(block.click.?[1].button == 5); // scroll down
    try testing.expect(std.mem.eql(u8, block.click.?[1].command, "volume_step down"));
}
