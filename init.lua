ecosystem = {}

local path = core.get_modpath "ecosystem"
local S = core.get_translator "ecosystem"

ecosystem.get_modpath = path
ecosystem.get_translator = S

dofile (path .. "/compat/compat.lua")