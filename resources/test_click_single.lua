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
        -- Single table syntax for scroll up (button 4)
        click = { button = 4, command = "echo 'volume up'" },
    }),
})
