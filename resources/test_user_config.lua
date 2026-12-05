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
        -- User's desired config format (array of tables)
        click = { 
            -- button ( 1 = left | 2 = right | 3 = middle | 4 = scroll up | 5 = scroll down)
            { button = 4, command = "volume_step up" },
            { button = 5, command = "volume_step down" }
        },
    }),
})
