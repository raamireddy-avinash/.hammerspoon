hs.console.clearConsole()

local _ = require('scripts.Common')
local _ = require("scripts.OpenApps")
local _ = require("scripts.SwitchMonitors")
local _ = require('scripts.WindowManagement')
local _ = require('scripts.VSCodeNavigation')
local _ = require('scripts.KeyboardManagement')

local modifier = {"alt", "shift"}
local hyper = {"⌘", "⌥", "⌃", "⇧"}

-- Open apps
openAllAppsWithFocus(modifier)
openAllAppsWithFocus(hyper)
bind("cmd", "E", function() openAppAndMoveCursor("Finder") end)

-- Switch Monitors
bind(modifier, "tab", moveToNextScreen)

-- Window Management
bindWindows(modifier)

-- -- Window Cycling
bindWindowCycling()

-- Setup VS Code mouse navigation with custom mouse modifiers
local vscodeNavConfig = {
    leftClickModifier = "ctrl",     -- Ctrl + Left Click = Back
    rightClickModifier = "ctrl"     -- Ctrl + Right Click = Forward
}
setupVSCodeNavigation(vscodeNavConfig)

-- Keyboard Management
bind({"ctrl", "cmd", "alt"}, "K", startCleaning)
