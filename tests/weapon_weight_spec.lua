local path = "gamemodes/ix_cotz/schema/items/base/sh_newweapons.lua"
local file = assert(io.open(path))
local source = file:read("*a")
file:close()

ITEM = {}
assert(load(assert(source:match("(function ITEM:GetWeight%(%)\n.-\nend)")), "@" .. path))()

function IsValid(value)
	return value ~= nil
end

local data = {}
local item = setmetatable({class = "test_weapon", unloadedweight = 1.6, bulletweight = 0.012}, {__index = ITEM})
function item:GetData(key, fallback)
	return data[key] == nil and fallback or data[key]
end

local clip = 0
local weapon = {ixItem = item, Clip1 = function() return clip end}
local owner = {GetWeapon = function(_, class)
	assert(class == item.class)

	return weapon
end}

function item:GetOwner()
	return owner
end

local function checkWeight(expected)
	assert(math.abs(item:GetWeight() - expected) < 0.000001)
end

checkWeight(1.6)
data.ammo = 30
checkWeight(1.96)
data.equip = true
weapon.ixAmmoRestorePending = true
checkWeight(1.96)
weapon.ixAmmoRestorePending = nil
clip = 20
checkWeight(1.84)
clip = 0
checkWeight(1.6)
weapon.ixItem = {}
checkWeight(1.96)
weapon.ixItem = item
clip = -1
checkWeight(1.6)
data.weight = 2
clip = 10
checkWeight(2.12)
CLIENT = true
weapon.ixItem = nil
checkWeight(2.12)
item.bulletweight = nil
checkWeight(2)
