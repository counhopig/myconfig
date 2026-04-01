local wezterm = require("wezterm")
local M = {}

function M.keyBind()
	local keys = { -- 清屏
		{
			key = "k",
			mods = "ALT",
			action = wezterm.action.Multiple({
				wezterm.action.ClearScrollback("ScrollbackAndViewport"),
				wezterm.action.SendKey({
					key = "L",
					mods = "CTRL",
				}),
			}),
		},
		{ -- 控制左右移动面板
			key = "LeftArrow",
			mods = "ALT",
			action = wezterm.action({
				ActivateTabRelative = -1,
			}),
		},
		{
			key = "RightArrow",
			mods = "ALT",
			action = wezterm.action({
				ActivateTabRelative = 1,
			}),
		},
		{ -- 搜索
			key = "f",
			mods = "ALT",
			action = wezterm.action.Search({
				CaseInSensitiveString = "", -- 大小写不敏感
				-- CaseSensitiveString = ''-- 大小写敏感
			}),
		},
		{ -- 关闭当前窗口
			key = "w",
			mods = "ALT",
			action = wezterm.action.CloseCurrentTab({
				confirm = true,
			}),
		},
		{ -- 展示启动器
			key = "l",
			mods = "CTRL|SHIFT",
			action = wezterm.action.ShowLauncher,
		},
		{
			key = "t",
			mods = "ALT",
			action = wezterm.action({
				SpawnTab = "CurrentPaneDomain",
			}),
		},
		{ key = "1", mods = "ALT", action = wezterm.action.ActivateTab(0) },
		{ key = "2", mods = "ALT", action = wezterm.action.ActivateTab(1) },
		{ key = "3", mods = "ALT", action = wezterm.action.ActivateTab(2) },
		{ key = "4", mods = "ALT", action = wezterm.action.ActivateTab(3) },
		{ key = "5", mods = "ALT", action = wezterm.action.ActivateTab(4) },
		{ key = "6", mods = "ALT", action = wezterm.action.ActivateTab(5) },
		{ key = "7", mods = "ALT", action = wezterm.action.ActivateTab(6) },
		{ key = "8", mods = "ALT", action = wezterm.action.ActivateTab(7) },
		{ key = "9", mods = "ALT", action = wezterm.action.ActivateTab(8) },
		{ -- 快速移动到行首行尾
			key = "LeftArrow",
			mods = "ALT",
			action = wezterm.action.SendKey({
				key = "Home",
				mods = "NONE",
			}),
		},
		{
			key = "RightArrow",
			mods = "ALT",
			action = wezterm.action.SendKey({
				key = "End",
				mods = "NONE",
			}),
		},
	}
	return keys
end

return M
