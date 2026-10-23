hl.config({
	general = {
		gaps_in = 25,
		gaps_out = 34,

		border_size = 2,
col = {
        active_border = {
                colors = {
                        "#E4A5B5",
                        "#C9B7DB",
                },
                angle = 45
        },
        inactive_border = "rgba(DCC9D066)",
},

		-- Set to true to enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = false,

		allow_tearing = false,

		layout = "dwindle",
	},

	decoration = {
		rounding = 16,
		rounding_power = 2,

		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
			range = 6,
			render_power = 3,
			color = 0xee241820,
		},
		blur = {
			enabled = true,
			-- variant = "frost", TODO after feature comes to lts
			-- if lucky drops :D
			size = 5,
			passes = 2,
			noise = 0.06,
			contrast = 0.9,
			brightness = 0.85,
			vibrancy = 0.3,
			new_optimizations = true,
		},
	},

	animations = {
		enabled = true,
	},
})
