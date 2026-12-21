-- Suppress maximize events
local suppressMaximizeRule = hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

-- Fix XWayland drags
hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },

    no_focus = true,
})

hl.on("workspace.created", function(ws)
    if ws.name ~= "special:music" or not ws.is_empty then
        return
    end

    -- Avoid spawning a second music window if one already exists.
    if #hl.get_windows({ class = "music-scratchpad" }) > 0 then
        return
    end

    hl.exec_cmd(
        [[amberol]],
        { workspace = "special:music silent" }
    )
end)

hl.window_rule({
    match = {
        class = "^io\\.bassi\\.Amberol$",
    },
    center = true,
    float = true,
    size = { 800, 600 },
})

hl.on("window.open", function(win)
    if win.workspace.name ~= "special:music" then
        return
    end

    if win.class == "io.bassi.Amberol" then
        return
    end

    -- Move other windows to workspace 1
    hl.dispatch(hl.dsp.window.move({
        window = win,
        workspace = "1",
        follow = false,
    }))
end)

hl.on("window.move_to_workspace", function(win, ws)
    if win.class ~= "io.bassi.Amberol" then
        return
    end

    if ws.name == "special:music" then
        return
    end

    -- Keep Amberol in the music workspace
    hl.dispatch(hl.dsp.window.move({
        window = win,
        workspace = "special:music",
        follow = false,
    }))
end)