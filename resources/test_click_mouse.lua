oxwm.set_terminal("st")
oxwm.set_modkey("Mod1")
oxwm.set_tags({ "1" })
oxwm.bar.set_blocks({
    oxwm.bar.block.static({
        text = "VOL",
        format = "",
        interval = 999999999,
        color = 0x9ece6a,
        underline = true,
        mouse_up = "echo 'scroll up'",
        mouse_down = "echo 'scroll down'",
    }),
})
