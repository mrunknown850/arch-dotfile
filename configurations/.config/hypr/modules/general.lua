--#########################
-- HYPRLAND GENERAL CONFIG
--#########################
hl.config({
	-- General
	general = {
		gaps_in = 1,
		gaps_out = 3,
		border_size = 1,
		resize_on_border = true,
		allow_tearing = true,
		layout = "dwindle",
	},
	animations = {
		enabled = true,
	},

	-- Group control
	group = {
		groupbar = {
			font_size = 12,
			stacked = true,
			indicator_gap = 0,
			indicator_height = 21,
		},
	},

	-- Layout specific
	dwindle = {
		preserve_split = true,
	},

	master = {
		new_status = "slave",
		mfact = 0.6,
		new_on_top = true,
		orientation = left,
	},

	scrolling = {
		column_width = 0.6,
		direction = right,
	},

	-- Misc
	misc = {
		initial_workspace_tracking = 0,
		force_default_wallpaper = 0,
		disable_hyprland_logo = true,
		animate_manual_resizes = true,
		disable_splash_rendering = true,
		focus_on_activate = false,
	},
})
