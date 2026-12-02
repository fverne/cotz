SERVER = true
ix, Schema = {}, {}
dofile("gamemodes/ix_cotz/schema/libs/sh_firearm_migration.lua")

function table.Copy(source)
	local result = {}
	for key, value in pairs(source) do
		result[key] = type(value) == "table" and table.Copy(value) or value
	end

	return result
end

local saves = 0
local character = {
	stock = {vendor = {fort12 = {count = 3}, akm = {count = 2}, akms = {count = 0}}},
	offers = {offer = {choices = {{items = {{item = "fnfal", quantity = 1}}}}}},
	progression = {lines = {["v3/sidearms/fort12"] = {
		completed = true,
		pendingRewards = {{item = "fort12", data = {durability = 42}}},
	}}},
	GetVendorStock = function(self) return self.stock end,
	SetVendorStock = function(self, stock)
		self.stock = stock
		saves = saves + 1
	end,
	workshop = {pending = {{item = "weapon_barrel_lax410", token = "1/1"}}},
	GetInventory = function(self) return self.inventory end,
	GetData = function(self, key)
		return key == "taskRewardOffers" and self.offers or self.workshop
	end,
	SetData = function(self, key, value)
		if key == "taskRewardOffers" then
			self.offers = value
		else
			assert(key == "weaponWorkshop")
			self.workshop = value
		end
		saves = saves + 1
	end,
}

ix.progression = {
	GetCharacterProgression = function(value) return table.Copy(value.progression) end,
	SetCharacterProgression = function(value, record)
		value.progression = record
		saves = saves + 1
	end,
}

ix.firearmMigration.MigrateCharacter(character)
assert(character.stock.vendor.fort17.count == 3 and not character.stock.vendor.fort12)
assert(character.stock.vendor.akms.count == 0 and not character.stock.vendor.akm)
assert(character.offers.offer.choices[1].items[1].item == "sa58")
assert(character.workshop.pending[1].item == "weapon_barrel_lax410s" and character.workshop.pending[1].token == "1/1")
local line = character.progression.lines["v3/sidearms/fort12"]
assert(line.completed and line.pendingRewards[1].item == "fort17" and line.pendingRewards[1].data.durability == 42)
ix.firearmMigration.MigrateCharacter(character)
assert(saves == 4, "a second load makes no writes")

local drops = {{"fort12", {ammo = 2}}, {"ppsh", {ammo = 16}}}
ix.firearmMigration.MigrateDroppedItems(drops)
assert(drops[1][1] == "fort17" and drops[1][2].ammo == 2 and drops[2][1] == "ppsh")
assert(ix.firearmMigration.OriginalID("fort17") == "fort12", "existing workshop parts use their original IDs")
assert(ix.firearmMigration.ResolveID("glock17_bruder") == "glock17")
assert(ix.firearmMigration.OriginalID("glock19") == "glock18")
local glockStock = {glock18 = 2, glock19_hornet = 1}
assert(ix.firearmMigration.RemapKeys(glockStock))
assert(glockStock.glock19 == 1 and not glockStock.glock18 and not glockStock.glock19_hornet)

local function equippedItem(id, uniqueID)
	return {
		id = id,
		uniqueID = uniqueID,
		weaponCategory = "secondary",
		data = {equip = true, ammo = 2},
		GetData = function(self, key) return self.data[key] end,
		SetData = function(self, key, value) self.data[key] = value end,
	}
end
local first, second = equippedItem(1, "mts255"), equippedItem(2, "mts255")
local sidearm = equippedItem(3, "fort17")
local items = {second, first}
character.inventory = {GetItems = function() return items end}
ix.firearmMigration.MigrateCharacter(character)
assert(first.data.equip and not second.data.equip and second.data.ammo == 2)
items[#items + 1] = sidearm
ix.firearmMigration.MigrateCharacter(character)
assert(sidearm.data.equip and not first.data.equip and first.data.ammo == 2)
