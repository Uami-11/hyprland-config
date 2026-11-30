-- This file sources other files in `hyprland` and `custom` folders
-- You wanna add your stuff in files in `custom`

-- Internal stuff --
require("hyprland.lib")
require("hyprland.services")

-- Environment variables --
require("hyprland.env")
if is_file_exists(HOME .. "/.config/hypr/custom/env.lua") then
	require("custom.env")
end

-- Default configurations --
require("hyprland.execs")
require("hyprland.general")
require("hyprland.rules")
require("hyprland.colors")
require("hyprland.keybinds")

-- Custom configurations --
if is_file_exists(HOME .. "/.config/hypr/custom/execs.lua") then
	require("custom.execs")
end
if is_file_exists(HOME .. "/.config/hypr/custom/general.lua") then
	require("custom.general")
end
if is_file_exists(HOME .. "/.config/hypr/custom/rules.lua") then
	require("custom.rules")
end
if is_file_exists(HOME .. "/.config/hypr/custom/keybinds.lua") then
	require("custom.keybinds")
end

-- nwg-displays support --
if is_file_exists(HOME .. "/.config/hypr/workspaces.lua") then
	require("workspaces")
end
if is_file_exists(HOME .. "/.config/hypr/monitors.lua") then
	require("monitors")
end

-- Shell overrides --
require("hyprland.shellOverrides.main")

-- Bind the dedicated calculator key to open KCalc
hl.bind("XF86Calculator", hl.dsp.exec_cmd("kcalc"), { description = "Launch KCalc" })

hl.config({
	misc = {
		bell_sound = "none",
	},
})

-- Enter passthrough mode (all Hyprland binds disabled)
hl.bind("SUPER + F12", hl.dsp.submap("passthru"))

-- Inside this submap, only one bind exists: the way out
hl.define_submap("passthru", function()
	hl.bind("SUPER + F12", hl.dsp.submap("reset"))
end)
