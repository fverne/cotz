-- Loads real GAMMA SWEP configs through cotz_gamma/magazine.lua with CW stubs: the Ammo slot follows the calibre's
-- registered variants, chained shotgun sequences play their second clip's sound, and suppressors carry their
-- third-person shift.
CLIENT = true
SERVER = false
AddCSLuaFile = function() end
include = function(path) return dofile("lua/" .. path) end
Vector = function(x, y, z) return {x = x or 0, y = y or 0, z = z or 0} end
Angle = function(p, y, r) return {p = p or 0, y = y or 0, r = r or 0} end
table.Copy = function(values)
	local result = {}
	for key, value in pairs(values) do
		result[key] = value
	end
	return result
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
for _, name in ipairs({"12 Gauge -SG-", "12 Gauge -TR-", "12 Gauge -DT-", "12 Gauge -MG-", "5.56x45MM -AP-",
	"5.56x45MM -HP-"}) do
	CustomizableWeaponry.ammoTypes[name] = {}
end

local function load(class)
	SWEP = {}
	dofile("lua/weapons/" .. class .. "/shared.lua")
	return SWEP
end

local shotgun = load("cw_cotz_gamma_mp153")
local slot = shotgun.Attachments["+reload"]
assert(slot and slot.header == "Ammo", "12 gauge ports get an Ammo slot")
assert(table.concat(slot.atts, " ") == "am_slugrounds am_trishot am_dartrounds am_magnumbuck",
	"12 gauge offers the registered shotgun variants")
local start = shotgun.Sounds.reload_start_empty
assert(start and start[#start].sound == "COTZ_GAMMA_MP153_RELOAD_START_EMPTY_2",
	"the empty start plays the first shell's sound")
assert(registered.COTZ_GAMMA_MP153_RELOAD_START_EMPTY_2, "the first shell's cue is registered")

local rifle = load("cw_cotz_gamma_ak5c_bas")
assert(table.concat(rifle.Attachments["+reload"].atts, " ") == "am_hollowpoint am_armorpiercing",
	"5.56 ports offer HP and AP")
local suppressor = rifle.AttachmentModelsVM[rifle.Attachments[1].atts[1]]
assert(suppressor.worldShift and suppressor.worldShift.x > 0, "the suppressor carries its third-person shift")

local noVariants = load("cw_cotz_gamma_toz106")
assert(not (noVariants.Attachments or {})["+reload"], "20x70MM has no registered variants")
