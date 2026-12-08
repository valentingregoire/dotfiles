local wezterm = require("wezterm")
local action = wezterm.action

local WORKSPACE_HOME = "  home"
local WORKSPACE_NVIM = "  nvim"
local WORKSPACE_SSH = "󰣀  ssh"
local WORKSPACE_NOTES = "  Notes"

local config
if wezterm.config_builder then
	config = wezterm.config_builder()
else
	config = {}
end
-- config.enable_kitty_keyboard = true
local keymap = {
	{
		key = "w",
		mods = "LEADER",
		action = action.ActivateKeyTable({
			name = "workspaces",
			one_shot = true,
		}),
	},
	{
		key = "Enter",
		mods = "SHIFT",
		action = wezterm.action.SendString("\x0a"),
	},
	-- jump pane
	-- {
	-- 	key = "h",
	-- 	mods = "CTRL|SHIFT",
	-- 	action = action.ActivatePaneDirection("Left"),
	-- },
	-- {
	-- 	key = "j",
	-- 	mods = "CTRL|SHIFT",
	-- 	action = action.ActivatePaneDirection("Down"),
	-- },
	-- {
	-- 	key = "k",
	-- 	mods = "CTRL|SHIFT",
	-- 	action = action.ActivatePaneDirection("Up"),
	-- },
	-- {
	-- 	key = "l",
	-- 	mods = "CTRL|SHIFT",
	-- 	action = action.ActivatePaneDirection("Right"),
	-- },
}

config.key_tables = {
	workspaces = {
		{
			key = "l",
			action = action.ShowLauncherArgs({
				flags = "FUZZY|WORKSPACES",
			}),
		},
		{
			key = "h",
			action = action.SwitchToWorkspace({
				name = WORKSPACE_HOME,
			}),
		},
		{
			key = "v",
			action = action.SwitchToWorkspace({
				name = WORKSPACE_NVIM,
			}),
		},
		{
			key = "s",
			action = action.SwitchToWorkspace({
				name = WORKSPACE_SSH,
			}),
		},
		{
			key = "n",
			action = action.SwitchToWorkspace({
				name = WORKSPACE_NOTES,
			}),
		},
		{ key = "Escape", action = "PopKeyTable" },
	},
}

for i = 1, 9 do
	table.insert(keymap, {
		key = tostring(i),
		mods = "ALT",
		action = action.ActivateTab(i - 1),
	})
end

config.leader = { key = " ", mods = "CTRL|ALT", timeout_milliseconds = 1000 }
config.enable_wayland = false
config.show_new_tab_button_in_tab_bar = false
-- config.color_scheme = "Brogrammer"
-- color_scheme = "VSCodeDark+ (Gogh)",
-- color_scheme = "Thayer Bright",
config.color_scheme = "Dark+"
-- config.freetype_load_target = "Normal"
-- config.freetype_load_flags = "NO_HINTING"
-- config.window_background_opacity = 0.8
-- config.font = wezterm.font("Victor Mono")
-- config.font = wezterm.font("Comfortaa")
-- config.font = wezterm.font("Comfortaa Nerd Font")
-- config.font = wezterm.font("SpaceMono Nerd Font Mono")
-- config.font = wezterm.font("UbuntuMono Nerd Font Mono")
-- config.font = wezterm.font("AtkynsonMono Nerd Font Mono")
-- config.font = wezterm.font("CaskaydiaCove Nerd Font Mono")
config.font = wezterm.font("LythMonoRound Nerd Font")

config.font_size = 15
config.line_height = 1.0
config.cell_width = 1.0
-- config.hide_tab_bar_if_only_one_tab = true
config.enable_scroll_bar = true
config.window_decorations = "NONE"
config.scrollback_lines = 10000

config.keys = keymap

config.window_padding = { left = 5, right = 5, top = 0, bottom = 2 }
config.initial_rows = 36 -- 24
config.initial_cols = 120 -- 80
-- visual_bell = {
--   fade_in_duration_ms = 75,
--   fade_out_duration_ms = 75,
--   target = 'CursorColor',
-- },

config.window_frame = {
	-- font = wezterm.font({ family = "MesloLGS" }),
	font = wezterm.font({ family = "Victor Mono SemiBold" }),
	-- active_titlebar_bg = "#101010",
	active_titlebar_bg = "#1e1e1e",
}

config.colors = {
	tab_bar = {
		active_tab = {
			bg_color = "#1E1E1E",
			fg_color = "#D4D4D4",
			intensity = "Bold",
		},
		inactive_tab = { bg_color = "#161616", fg_color = "#808080" },
		new_tab = { bg_color = "#101010", fg_color = "#808080" },
	},
}

-- Tab bar
-- I don't like the look of "fancy" tab bar
config.use_fancy_tab_bar = false
config.status_update_interval = 1000

-- Workspaces
config.default_workspace = WORKSPACE_HOME

-- Quick Select Mode Patterns
config.quick_select_patterns = {
	-- match things that look like sha1 hashes
	-- (this is actually one of the default patterns)
	"[0-9a-f]{7,40}",
	"^[a-z0-9][-a-z0-9]*[a-z0-9]+", -- K8S Pod name
}

wezterm.on("update-status", function(window, pane)
	-- Workspace name
	local stat = window:active_workspace()
	-- local stat_color = "#3584E4"
	local stat_color = "#f7768e"
	-- It's a little silly to have workspace name all the time
	-- Utilize this to display LDR or current key table name
	if window:active_key_table() then
		stat = "󱕵  " .. window:active_key_table()
		stat_color = "#7dcfff"
	end
	if window:leader_is_active() then
		stat = "  LDR"
		-- stat = "LDR"
		stat_color = "#bb9af7"
	end

	local basename = function(s)
		-- Nothing a little regex can't fix
		return string.gsub(s, "(.*[/\\])(.*)", "%2")
	end

	-- Current working directory
	local cwd = pane:get_current_working_dir()
	if cwd then
		if type(cwd) == "userdata" then
			-- Wezterm introduced the URL object in 20240127-113634-bbcac864
			cwd = basename(cwd.file_path)
		else
			-- 20230712-072601-f4abf8fd or earlier version
			cwd = basename(cwd)
		end
	else
		cwd = ""
	end

	-- Current command
	local cmd = pane:get_foreground_process_name()
	-- CWD and CMD could be nil (e.g. viewing log using Ctrl-Alt-l)
	cmd = cmd and basename(cmd) or ""

	-- Time
	local time = wezterm.strftime("%H:%M")

	-- Left status (left of the tab line)
	window:set_left_status(wezterm.format({
		-- workspace, leader, key table
		-- { Foreground = { Color = stat_color } },
		-- { Text = "" },
		-- "ResetAttributes",
		-- { Background = { Color = stat_color } },
		-- { Foreground = { Color = "#333333" } },
		-- { Text = stat },
		-- "ResetAttributes",
		-- { Foreground = { Color = stat_color } },
		-- { Text = "" },

		-- cwd
		{ Foreground = { Color = "#3584E4" } },
		{ Text = "" },
		"ResetAttributes",
		{ Background = { Color = "#3584E4" } },
		{ Text = "" .. wezterm.nerdfonts.md_folder .. "  " .. cwd .. "" },
		"ResetAttributes",
		{ Foreground = { Color = "#3584E4" } },
		{ Text = "" },
		-- { Text = " " },
	}))

	-- Right status
	window:set_right_status(wezterm.format({
		-- Wezterm has a built-in nerd fonts
		-- https://wezfurlong.org/wezterm/config/lua/wezterm/nerdfonts.html

		-- cmd
		{ Foreground = { Color = "#ffc300" } },
		{ Text = "" },
		"ResetAttributes",
		{ Background = { Color = "#ffc300" } },
		{ Foreground = { Color = "#333333" } },
		{ Text = "" .. (cmd == "nvim" and " " or cmd == "zsh" and " " or "󰅩 ") .. " " .. cmd .. "" },
		"ResetAttributes",
		{ Foreground = { Color = "#ffc300" } },
		{ Text = "" },
		{ Text = " " },

		-- clock
		{ Foreground = { Color = "#90ee90" } },
		{ Text = "" },
		"ResetAttributes",
		{ Background = { Color = "#90ee90" } },
		{ Foreground = { Color = "#333333" } },
		{ Text = "" .. wezterm.nerdfonts.md_clock .. "  " .. time .. "" },
		"ResetAttributes",
		{ Foreground = { Color = "#90ee90" } },
		{ Text = "" },
	}))
end)

return config
