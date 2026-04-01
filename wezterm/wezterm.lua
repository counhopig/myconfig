local wezterm = require("wezterm")

local launch_menu = {}
local default_prog = {}
local set_environment_variables = {}

if wezterm.target_triple == "x86_64-unknown-linux-gnu" then
	table.insert(launch_menu, {
		label = "zsh",
		args = { "/bin/zsh", "-l" },
	})
	default_prog = { "/bin/zsh", "-l" }
	keybind_module = require("key-bind-linux")
elseif wezterm.target_triple == "x86_64-apple-darwin" then
	table.insert(launch_menu, {
		label = "Zsh-NewWindow",
		args = { "/bin/zsh", "-l" },
	})
	default_prog = { "/bin/zsh", "-l" }
	require("key-bind-mac")
elseif wezterm.target_triple == "aarch64-apple-darwin" then
	table.insert(launch_menu, {
		label = "zsh",
		args = { "/opt/homebrew/bin/zsh", "-l" },
	})
	default_prog = { "/bin/zsh", "-l" }
	require("key-bind-mac")
end

-- require 'key-bind-linux'
local tab_config = require("tab-title")

local config = {
	font = wezterm.font_with_fallback({
		{
			family = "Maple Mono NF CN",
		},
	}),
	-- font = wezterm.font_with_fallback({
	-- 	{
	-- 		family = "FiraCode Nerd Font Mono",
	-- 	},
	-- }),


	font_size = 16,
	color_scheme = "Catppuccin Mocha",

	-- use_fancy_tab_bar = false,
	-- use_fancy_tab_bar = true,
	hide_tab_bar_if_only_one_tab = true,
	show_new_tab_button_in_tab_bar = false,
	window_background_opacity = 0.9,
	text_background_opacity = 0.9,
	-- window_decorations = "RESIZE",
	-- adjust_window_size_when_changing_font_size = false,
	-- macos_window_background_blur = 0,

	window_padding = {
		left = 15,
		right = 0,
		top = 12,
		bottom = 0,
	},

	default_cursor_style = "BlinkingBar",
	cursor_thickness = 2,
	cursor_blink_rate = 500,
	default_prog = default_prog,

	disable_default_key_bindings = false,
	-- Allow using ^ with single key press.
	use_dead_keys = false,
	set_environment_variables = set_environment_variables,
	keys = keybind_module.keyBind(),
}

-- Apply the tab configuration
config.window_frame = tab_config.window_frame

return config
