-----------------------
----- DEFAULT ----------
------------------------
local terminal    = "kitty"
local fileManager = "nautilus"
local menu        = "rofi -show drun -show-icons"
local calendar    = "gsimplecal"
local emojie      = "rofimoji --selector fuzzel --typer wtype --action type"

hl.on("hyprland.start", function()
	hl.exec_cmd("waybar")
        hl.exec_cmd("awww-daemon")
        hl.exec_cmd("swaync")
        hl.exec_cmd("sleep 0.5 && zsh $HOME/.config/hypr/scripts/wall-start.sh")
        hl.exec_cmd("wl-paste --type text --watch cliphist store")
        hl.exec_cmd("wl-paste --type image --watch cliphist store")
        -- hypridle is not installed; start it only if it is available.
        hl.exec_cmd("command -v hypridle >/dev/null 2>&1 && hypridle")
        hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
        -- Capture diagnostics if Firefox/compositor next stalls (read-only)
        hl.exec_cmd("/home/dulsara/.local/bin/ff-freeze-watch --bg")
        hl.exec_cmd("sudo cupsaccept HP_Smart_Tank_210_220")
        h1.exec_cmd("sudo cupsenable HP_Smart_Tank_210_220")
end)

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"

hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + Q", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(calendar))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(emojie))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

-- MUSIC
hl.bind(
        "SUPER + SPACE",
        hl.dsp.workspace.toggle_special("music")
)

-- BACKGROUND
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("zsh $HOME/.config/hypr/scripts/bg.sh"))
hl.bind(mainMod .. " + U", hl.dsp.exec_cmd("zsh $HOME/.config/hypr/scripts/update-notify.sh"))
hl.bind("SUPER + L", hl.dsp.exec_cmd("pkill -x wlogout || wlogout"))

-- CLIPBOARD
hl.bind(
        mainMod .. " + V",
        hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy")
)

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })



-- Window size
hl.bind("ALT + LEFT",
        hl.dsp.window.resize({ x = -10, y = 0, relative = true }),
        { repeating = true })

hl.bind("ALT + RIGHT",
        hl.dsp.window.resize({ x = 10, y = 0, relative = true }),
        { repeating = true })

hl.bind("ALT + UP",
        hl.dsp.window.resize({ x = 0, y = -10, relative = true }),
        { repeating = true })

hl.bind("ALT + DOWN",
        hl.dsp.window.resize({ x = 0, y = 10, relative = true }),
        { repeating = true })