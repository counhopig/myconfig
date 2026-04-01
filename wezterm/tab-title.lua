local wezterm = require("wezterm")

local M = {}

M.window_frame = {
	-- The overall background color of the tab bar when
	-- the window is focused
	active_titlebar_bg = "#282a36",
	font_size = 12,
}

local SOLID_LEFT_ARROW = wezterm.nerdfonts.ple_left_half_circle_thick --[[ '' ]]
local SOLID_RIGHT_ARROW = wezterm.nerdfonts.ple_right_half_circle_thick --[[ '' ]]

-- This function returns the suggested title for a tab.
-- It prefers the title that was set via `tab:set_title()`
-- or `wezterm cli set-tab-title`, but falls back to the
-- title of the active pane in that tab.
local function tab_title(tab_info)
	local title = tab_info.tab_title
	-- if the tab title is explicitly set, take that
	if title and #title > 0 then
		return title
	end
	-- Otherwise, use the title from the active pane
	-- in that tab
	return tab_info.active_pane.title
end

wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
	local edge_background = "#282a36"
	local background = "#45475a"
	local foreground = "#f8f8f2"

	if tab.is_active then
		background = "#CBA6F7"
		foreground = "#333333"
	elseif hover then
		background = "#282a36"
		foreground = "#f8f8f2"
	end

	local edge_foreground = background

	local title = tab_title(tab)

	-- ensure that the titles fit in the available space,
	-- and that we have room for the edges.
	title = wezterm.truncate_right(title, max_width - 2)

	return {
		{ Background = { Color = edge_background } },
		{ Foreground = { Color = edge_foreground } },
		{ Text = SOLID_LEFT_ARROW },
		{ Background = { Color = background } },
		{ Foreground = { Color = foreground } },
		{ Text = " " .. title .. " " }, -- 添加空格增加间距
		{ Background = { Color = edge_background } },
		{ Foreground = { Color = edge_foreground } },
		{ Text = SOLID_RIGHT_ARROW },
	}
end)

return M
