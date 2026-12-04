local refresh
hook = {
	Add = function(event, _, callback)
		assert(event == "PreReloadToolsMenu")
		refresh = callback
	end,
}
include = function(path) return dofile("lua/" .. path) end
istable = function(value) return type(value) == "table" end
string.StartWith = function(value, prefix) return value:sub(1, #prefix) == prefix end

local definitions, entries = {}, {}
weapons = {
	GetStored = function(class) return definitions[class] end,
	Get = function(class) return definitions[class] end,
}
list = {GetForEdit = function() return entries end}
ix = {item = {list = {
	gameplay = {class = "cw_gameplay", weaponCategory = "primary"},
}}}

local function add(class, ammo, damage, worldModel)
	definitions[class] = {
		CW20Weapon = true, CotzGammaHands = true, Spawnable = true, WorldModel = worldModel or "models/same.mdl",
		Damage = damage, Primary = {Ammo = ammo, ClipSize = 12}, FireModes = {"semi"},
	}
	entries[class] = {Spawnable = true, AdminOnly = true}
end

add("cw_cotz_gamma_clone", "12 Gauge", 42)
add("cw_gameplay", "12 Gauge", 42)
add("cw_different_damage", "12 Gauge", 45)
add("cw_different_ammo", "20x70MM", 42)
add("cw_different_model", "12 Gauge", 42, "models/other.mdl")
add("cw_different_clip", "12 Gauge", 42)
definitions.cw_different_clip.Primary.ClipSize = 6

dofile("lua/autorun/client/cotz_firearm_spawnmenu.lua")
refresh()
assert(not entries.cw_cotz_gamma_clone.Spawnable and definitions.cw_cotz_gamma_clone.Spawnable)
assert(entries.cw_gameplay.Spawnable and entries.cw_gameplay.Category == "GAMMA Weapons (12 Gauge)")
assert(entries.cw_different_damage.Spawnable and entries.cw_different_ammo.Spawnable)
assert(entries.cw_different_ammo.Category == "GAMMA Weapons (20 Gauge)")
assert(entries.cw_different_model.Spawnable and entries.cw_different_clip.Spawnable)

definitions.cw_cotz_gamma_clone.Damage = 43
refresh()
assert(entries.cw_cotz_gamma_clone.Spawnable, "a reload restores newly distinct entries")

local firearmMenu = include("cotz/firearm_spawnmenu.lua")
local itemWeapon = definitions.cw_gameplay
local itemDuplicates = firearmMenu.FindDuplicates({
	{id = "gameplay", model = itemWeapon.WorldModel, weapon = itemWeapon, item = {price = 100}},
	{id = "alias", model = itemWeapon.WorldModel, weapon = itemWeapon, item = {price = 100}},
	{id = "distinct", model = itemWeapon.WorldModel, weapon = itemWeapon, item = {price = 120}},
})
assert(itemDuplicates.alias and not itemDuplicates.distinct, "the Items tab keeps different item stats")
