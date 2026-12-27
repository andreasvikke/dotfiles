-- Hyprland 0.57+ configuration.
-- Resolve modules relative to this file, including during --verify-config.
local directory = debug.getinfo(1, "S").source:sub(2):match("(.*/)")
package.path = directory .. "?.lua;" .. package.path
require("lua.settings")
require("lua.monitors")
require("lua.animations")
require("lua.rules")
require("lua.keybindings")
require("lua.startup")
