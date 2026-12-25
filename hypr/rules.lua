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