local drawnMaterials, drawnText = {}, {}
local ammoName = "20x70MM"
local function noop() end

Material = function(path) return {path = path} end
Color = function(...) return {...} end
ScrW = function() return 1920 end
ScrH = function() return 1080 end
ScreenScale = function(size) return size end
IsValid = function(entity) return entity ~= nil end
math.Clamp = function(value, low, high) return math.min(math.max(value, low), high) end

surface = {
	CreateFont = noop,
	SetMaterial = function(material)
		assert(type(material) == "table" and material.path, "invalid HUD material")
		drawnMaterials[#drawnMaterials + 1] = material.path
	end,
	SetDrawColor = noop,
	DrawTexturedRect = noop,
	DrawTexturedRectUV = noop,
}
draw = {DrawText = function(value) drawnText[#drawnText + 1] = value end}
game = {GetAmmoName = function() return ammoName end}
language = {GetPhrase = function(value) return value end}
hook = {Add = noop}
net = {Receive = noop}
PLUGIN = {}
ix = {
	hud = {},
	util = {
		GetMaterial = function(value)
			if type(value) == "string" then return Material(value) end

			return value
		end,
		DrawStatusIcon = noop,
	},
	gui = {characterMenu = {IsVisible = function() return false end}},
	option = {Get = function() return false end},
	item = {list = {}},
	weapontables = {ammotypes = {["20x70MM"] = {uID = "20x70"}}},
}

local weapon = {
	GetPrimaryAmmoType = function() return 10 end,
	GetMaxClip1 = function() return 2 end,
	Clip1 = function() return 2 end,
	GetClass = function() return "cw_cotz_gamma_toz106" end,
	GetWeaponWear = function() return 100 end,
	FireMode = "bolt",
}
local player = {
	GetCharacter = function() return {} end,
	Alive = function() return true end,
	GetActiveWeapon = function() return weapon end,
	GetAmmoCount = function() return 18 end,
	Health = function() return 100 end,
	GetMaxHealth = function() return 100 end,
}
LocalPlayer = function() return player end

local path = "gamemodes/ix_cotz/plugins/stalkerhud/cl_plugin.lua"
local file = assert(io.open(path))
local source = file:read("*a"):gsub("!=", "~="):gsub("!", "not "):gsub("&&", " and ")
file:close()
assert(load(source, "@" .. path))()

ix.item.list["20x70"] = {width = 1}
PLUGIN:HUDPaint()
assert(drawnMaterials[1] == "stalker/ui/ammo.png" and #drawnMaterials == 2)
assert(drawnText[1] == "2" and drawnText[2] == "18", "missing icon leaves the ammo counters visible")

ITEM = {}
dofile("gamemodes/ix_cotz/schema/items/newammo/sh_20x70.lua")
ix.item.list["20x70"] = ITEM
drawnMaterials = {}
PLUGIN:HUDPaint()
assert(drawnMaterials[1] == ITEM.img.path and #drawnMaterials == 3, "TOZ-106 ammo displays its icon")

ammoName = "unregistered"
drawnMaterials, drawnText = {}, {}
PLUGIN:HUDPaint()
assert(drawnMaterials[1] == "stalker/ui/ammo.png" and #drawnMaterials == 2)
assert(drawnText[1] == "2" and drawnText[2] == "18", "unregistered ammo leaves the counters visible")

print("STALKER HUD ammo icon and missing-icon fallback checks passed")
