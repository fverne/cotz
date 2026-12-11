-- Stub the engine calls used to define a CW weapon. Tests decide which behavior to exercise.
CLIENT = true
SERVER = false
AddCSLuaFile = function() end
include = function(path)
	if path == "cl_hands.lua" then return end

	return dofile("lua/" .. path)
end
Vector = function(x, y, z) return {x = x or 0, y = y or 0, z = z or 0} end
Angle = function(p, y, r) return {p = p or 0, y = y or 0, r = r or 0} end
table.Copy = function(values)
	local result = {}
	for key, value in pairs(values) do
		result[key] = value
	end
	return result
end
table.Merge = function(target, source)
	for key, value in pairs(source) do
		target[key] = value
	end
	return target
end
table.GetKeys = function(values)
	local keys = {}
	for key in pairs(values) do
		keys[#keys + 1] = key
	end
	return keys
end
baseclass = {Get = function() return {} end}

local registered = {}
CustomizableWeaponry = {
	ammoTypes = {},
	addFireSound = function() end,
	addRegularSound = function() end,
	addReloadSound = function(_, name) registered[name] = true end,
}
game = {AddAmmoType = function() end}
language = {Add = function() end}
dofile("lua/cw/shared/cw_ammo.lua")

local function loadWeapon(class)
	SWEP = {Primary = {}}
	local path = "lua/weapons/" .. class
	local source = loadfile(path .. "/shared.lua") or assert(loadfile(path .. ".lua"))
	source()

	return SWEP
end

return loadWeapon, registered
