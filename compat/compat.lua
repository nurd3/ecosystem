local path = ecosystem.get_modpath
local gamedata = core.get_game_info()

-- util function for checking if file exists
local function file_exists(name)
    local f=io.open(name,"r")
    
    if f == nil then return false end

    io.close(f)
    return true
end

-- error handling
if gamedata and gamedata.id then
    local src = path.."/compat/games/" .. gamedata.id .. "/init.lua"
    -- game is supported?
    if file_exists(src) then
        dofile(src)
    else
        minetest.log("warning", "[MOD] ecosystem does not support game: " .. gamedata.id)
    end
else    -- theoretically this message shouldn't show up
    minetest.log("warning", "[MOD] ecosystem is confused how you're running this (invalid game data)")
end

for _, modname in ipairs(core.get_modnames()) do
    local src = path.."/compat/mods/" .. modname .. "/init.lua"
    -- game is supported?
    if file_exists(src) then
        dofile(src)
    else
        minetest.log("warning", "[MOD] ecosystem does not support mod: " .. modname)
    end
end