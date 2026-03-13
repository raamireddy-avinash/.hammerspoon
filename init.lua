local _ = require('scripts.Common')
local _ = require("scripts.OpenApps")
local _ = require("scripts.SwitchMonitors")
local _ = require('scripts.WindowManagement')
local _ = require('scripts.KeyboardManagement')

local modifier = {"alt", "shift"}
local hyper = {"⌘", "⌥", "⌃", "⇧"}

-- Open apps
openAllApps(modifier)
openAllApps(hyper)
bind("cmd", "E", open("Finder"))

-- Switch Monitors
bind(modifier, "tab", moveToNextScreen)

-- Window Management
bindWindows(modifier)
bindWindows(hyper)

-- Keyboard Management
bind({"ctrl", "cmd", "alt"}, "K", startCleaning)
