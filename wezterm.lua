local wezterm = require("wezterm")
local config = wezterm.config_builder()

config.leader = {
	mods = "CTRL",
	key = "b",
	timeout_ms = 1000,
}

config.font_size = 12
config.font = wezterm.font("MesloLGS NF")
config.send_composed_key_when_left_alt_is_pressed = true

local act = wezterm.action

config.keys = {
	-- Pane control
	{ key = "d", mods = "LEADER", action = act.TogglePaneZoomState },

	{
		key = "\\",
		mods = "LEADER",
		action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
	},
	{
		key = "|",
		mods = "LEADER",
		action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
	},
	{
		key = "-",
		mods = "LEADER",
		action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
	},
	{
		key = "_",
		mods = "LEADER",
		action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
	},

	-- Tab control
	{ key = "c", mods = "LEADER", action = act.SpawnTab("CurrentPaneDomain") },

	{ key = "1", mods = "LEADER", action = act.ActivateTab(0) },
	{ key = "2", mods = "LEADER", action = act.ActivateTab(1) },
	{ key = "3", mods = "LEADER", action = act.ActivateTab(2) },
	{ key = "4", mods = "LEADER", action = act.ActivateTab(3) },
	{ key = "5", mods = "LEADER", action = act.ActivateTab(4) },
	{ key = "6", mods = "LEADER", action = act.ActivateTab(5) },
	{ key = "7", mods = "LEADER", action = act.ActivateTab(6) },
	{ key = "8", mods = "LEADER", action = act.ActivateTab(7) },
	{ key = "9", mods = "LEADER", action = act.ActivateTab(8) },
	{ key = "[", mods = "CTRL",   action = act.ActivateTabRelative(-1) },
	{ key = "]", mods = "CTRL",   action = act.ActivateTabRelative(1) },

	-- Current Pane Navigation
	{
		key = "J",
		mods = "LEADER",
		action = act.ScrollByLine(1),
	},
	{
		key = "K",
		mods = "LEADER",
		action = act.ScrollByLine(-1),
	},
	{
		key = "D",
		mods = "LEADER",
		action = act.ScrollByLine(28),
	},
	{
		key = "U",
		mods = "LEADER",
		action = act.ScrollByLine(-28),
	},

	-- Pane navigation
	{
		key = "h",
		mods = "LEADER",
		action = act.ActivatePaneDirection("Left"),
	},
	{
		key = "l",
		mods = "LEADER",
		action = act.ActivatePaneDirection("Right"),
	},
	{
		key = "j",
		mods = "LEADER",
		action = act.ActivatePaneDirection("Down"),
	},
	{
		key = "k",
		mods = "LEADER",
		action = act.ActivatePaneDirection("Up"),
	},

	-- Resizing (using 'r' as the prefix for resizing)
	{
		key = "H",
		mods = "LEADER|SHIFT",
		action = act.AdjustPaneSize({ "Left", 5 }),
	},
	{
		key = "L",
		mods = "LEADER|SHIFT",
		action = act.AdjustPaneSize({ "Right", 5 }),
	},
	{
		key = "J",
		mods = "LEADER|SHIFT",
		action = act.AdjustPaneSize({ "Down", 5 }),
	},
	{
		key = "K",
		mods = "LEADER|SHIFT",
		action = act.AdjustPaneSize({ "Up", 5 }),
	},
	{
		key = "s",
		mods = "LEADER|CTRL",
		action = act.PromptInputLine({
			description = "Enter command to sync all panes:",
			action = wezterm.action.SpawnCommandInNewTab({
				label = "Synchronize Panes",
				args = { "cli", "set-pane-option", "synchronize-panes", "true" },
			}),
		}),
	},
}

return config
