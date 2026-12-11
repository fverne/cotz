SERVER = true
ix, Schema = {}, {}
include = function(path) return dofile("lua/" .. path) end
SortedPairs = pairs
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
	data = {},
	GetData = function(self, key)
		if key == "taskRewardOffers" then return self.offers end
		if key == "weaponWorkshop" then return self.workshop end

		return self.data[key]
	end,
	SetData = function(self, key, value)
		if key == "taskRewardOffers" then
			self.offers = value
		elseif key == "weaponWorkshop" then
			self.workshop = value
		else
			assert(key == "firearmReplacements2026")
			self.data[key] = value
		end
		saves = saves + 1
	end,
}

local stored = {}
ix.data = {
	Get = function(key) return stored[key] end,
	Set = function(key, value) stored[key] = value end,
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
assert(saves == 5, "a second load makes no writes")

local drops = {{"fort12", {ammo = 2}}, {"ppsh", {ammo = 16}}, {"gamma_ak12_custom", {ammo = 40}}}
ix.firearmMigration.MigrateDroppedItems(drops)
assert(drops[1][1] == "fort17" and drops[1][2].ammo == 2 and drops[2][1] == "ppsh")
assert(drops[3][1] == "ak12" and drops[3][2].ammo == 40 and drops[3][2].limitStoredAmmo)
ix.firearmMigration.MigrateDroppedItems(drops)
assert(drops[3][1] == "ak12" and drops[3][2].limitStoredAmmo)
assert(ix.firearmMigration.ResolveID("sks_545") == "sks_545")
assert(ix.firearmMigration.ResolveID("gamma_pl15_full_auto") == "gamma_pl15_full_auto")
assert(ix.firearmMigration.OriginalID("fort17") == "fort12", "existing workshop parts use their original IDs")
assert(ix.firearmMigration.ResolveID("glock17_bruder") == "glock17")
for i = 1, 4 do
	local knifeID = "knife" .. i
	assert(ix.firearmMigration.ResolveID("gamma_" .. knifeID) == knifeID)
	assert(ix.firearmMigration.ResolveID(knifeID) == knifeID)
end
for i = 5, 8 do
	local knifeID = "knife" .. i
	assert(ix.firearmMigration.ResolveID(knifeID) == "gamma_" .. knifeID)
	assert(ix.firearmMigration.ResolveID("gamma_" .. knifeID) == "gamma_" .. knifeID)
end
assert(ix.firearmMigration.OriginalID("glock19") == "glock18")
local glockStock = {glock18 = 2, glock19_hornet = 1}
assert(ix.firearmMigration.RemapKeys(glockStock))
assert(glockStock.glock19 == 1 and not glockStock.glock18 and not glockStock.glock19_hornet)
local ammoDrops = {{"45acp41", {quantity = 14}}, {"gamma_300winmagap", {quantity = 27}}}
ix.firearmMigration.MigrateDroppedItems(ammoDrops)
assert(ammoDrops[1][1] == "20x70" and ammoDrops[1][2].quantity == 14)
assert(ammoDrops[2][1] == "338lapuaap" and ammoDrops[2][2].quantity == 27)

character.stock.vendor.gamma_pm_bas = {count = 1}
character.workshop.pending[2] = {item = "gamma_ak12_custom_556x45", data = {ammo = 40}, token = "1/2"}
line.pendingRewards[2] = {item = "gamma_pm_9x19", data = {durability = 37, ammo = 6}}
ix.firearmMigration.MigrateCharacter(character)
assert(character.stock.vendor.makarov.count == 1 and not character.stock.vendor.gamma_pm_bas)
local converted = character.workshop.pending[2]
assert(converted.item == "gamma_ak12_m1_556x45" and converted.token == "1/2" and converted.data.limitStoredAmmo)
assert(converted.data.ammo == 40)
local pmReward = character.progression.lines["v3/sidearms/fort12"].pendingRewards[2]
assert(pmReward.item == "gamma_pm_custom_9x19" and pmReward.data.ammo == 6 and pmReward.data.durability == 37)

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

-- Removed guns convert once, so a later item may reuse an old ID.
local function removedGunOwner()
	local owner = table.Copy(character)
	owner.data, owner.inventory = {}, nil
	owner.stock = {vendor = {lugerp08 = {count = 1}, mr96 = {count = 2}, swr8 = {count = 3}}}
	owner.offers = {offer = {choices = {{items = {{item = "m4a1", quantity = 1}}}}}}
	owner.workshop = {pending = {{item = "weapon_receiver_sw500"}, {item = "weapon_barrel_m4a1"}}}
	owner.progression = {lines = {line = {pendingRewards = {{item = "w1895", data = {ammo = 5}}}}}}

	return owner
end

local owner = removedGunOwner()
ix.firearmMigration.MigrateCharacter(owner)
assert(owner.stock.vendor.p99.count == 1 and owner.stock.vendor.mp412 and not owner.stock.vendor.swr8)
assert(owner.offers.offer.choices[1].items[1].item == "m16a4")
assert(owner.workshop.pending[1].item == "weapon_receiver_deagle")
assert(owner.workshop.pending[2].item == "weapon_barrel_m4a1")
local reward = owner.progression.lines.line.pendingRewards[1]
assert(reward.item == "winchester1873" and reward.data.convertedFromAmmo == "7.62x54MMR")
owner.stock = {vendor = {lugerp08 = {count = 1}}}
ix.firearmMigration.MigrateCharacter(owner)
assert(owner.stock.vendor.lugerp08 and not owner.stock.vendor.p99, "replacements never run twice")

local data = {ammo = 32}
assert(ix.firearmMigration.Replace("mp40", data) == "mp34" and data.limitStoredAmmo)
assert(not ix.firearmMigration.Replace("p99", {}))
assert(ix.firearmMigration.Replace("swmodel29", {}) == "taurusragingbull")
assert(ix.firearmMigration.Replace("weapon_receiver_mateba", {}) == "weapon_receiver_taurusragingbull")

owner.workshop.pending = {{item = "weapon_barrel_deagle44", token = "1/1"}}
ix.firearmMigration.MigrateCharacter(owner)
assert(owner.workshop.pending[1].item == "weapon_barrel_taurusragingbull")
assert(owner.workshop.pending[1].token == "1/1")

stored = {}
drops = {{"taurusjudge", {ammo = 5}}, {"dp28"}}
ix.firearmMigration.MigrateDroppedItems(drops)
assert(drops[1][1] == "grizzly" and drops[1][2].convertedFromAmmo == ".45 ACP" and drops[2][1] == "rpk16")
drops = {{"dp28", {}}}
ix.firearmMigration.MigrateDroppedItems(drops)
assert(drops[1][1] == "dp28", "the dropped-item pool converts once")

local rows = {
	{item_id = 1, unique_id = "swr8", inventory_owner = "7", character_id = "9",
		data = {durability = 50, ammo = 8, ammoType = "AP", attachments = {"md_test"}}},
	{item_id = 2, unique_id = "weapon_barrel_dp28", inventory_owner = "0", character_id = "9", data = {}},
	{item_id = 3, unique_id = "m4a1", inventory_owner = "7", data = {}},
	{item_id = 4, unique_id = "lugerp08", inventory_owner = "NULL", character_id = "NULL", data = {}},
}
local updates, deleted, queries = {}, {}, {}
util = {JSONToTable = function(value) return value end}
math.Clamp = function(value, minimum, maximum) return math.max(minimum, math.min(maximum, value)) end
ix.weapontables = {ammotypes = {[".357 Magnum"] = {uID = "357magnum"}}, attachments = {md_test = {uID = "sight"}}}
ix.item = {list = {["357magnumap"] = {price = 1000, ammoAmount = 80}, sight = {price = 2000}}}
ix.weapontables.ammotypes["20x70MM"] = {uID = "20x70"}
ix.weapontables.ammosubtypes = {["41"] = {ammo = "20x70MM", baseAmmo = ".45 ACP"}}
ix.item.list["20x70"] = {price = 600, ammoAmount = 20}
local emptyJudge = ix.firearmMigration.BuybackValue("taurusjudge", {})
local loadedJudge = ix.firearmMigration.BuybackValue("taurusjudge", {ammoType = "41", ammo = 5})
assert(loadedJudge - emptyJudge == 45, "old alternate loads are paid at the 20-gauge box price")
mysql = {
	RawQuery = function(_, query, callback)
		if callback then
			callback(rows)
		else
			queries[#queries + 1] = query
		end
	end,
	Delete = function()
		local query = {}
		function query:Where(_, value) self.id = value end
		function query:Execute() deleted[self.id] = true end

		return query
	end,
	Update = function()
		local query = {values = {}}
		function query:Update(key, value) self.values[key] = value end
		function query:Where(_, value) self.id = value end
		function query:Execute() updates[self.id] = self.values end

		return query
	end,
}
stored = {}
ix.firearmMigration.ReplaceRemovedItemRows()
-- 12000 at half condition, a 2000 RU sight and a 100 RU tenth of a box, each at Gasket's 30%.
assert(queries[1] == "UPDATE ix_characters SET money = COALESCE(money, 0) + 2430 WHERE id = 7", queries[1])
assert(queries[2] == "UPDATE ix_characters SET money = COALESCE(money, 0) + 54 WHERE id = 9", queries[2])
assert(#queries == 2 and deleted[1] and deleted[2], "bought-back items are removed")
assert(updates[3].unique_id == "m16a4" and not deleted[3])
assert(not deleted[4] and not updates[4], "items nobody has handled are left alone")
queries = {}
ix.firearmMigration.ReplaceRemovedItemRows()
assert(#queries == 0, "the item table converts once")

-- Saved optics retain their actual identities, even when the new weapon cannot mount them.
table.HasValue = function(values, target)
	for _, value in pairs(values) do if value == target then return true end end

	return false
end
table.Add = function(target, source)
	for _, value in ipairs(source) do target[#target + 1] = value end

	return target
end
ix.item.list.scoped = {class = "cw_cotz_gamma_howa20"}
ix.item.list.bare = {validAttachments = {}}
ix.item.list.m16a4 = {validAttachments = {"md_gamma_uh2"}}
ix.item.list.zona_ak5c_isg = {class = "cw_cotz_zona_ak5c_isg"}
rows = {
	{item_id = 1, unique_id = "scoped", inventory_owner = "7",
		data = {attachments = {"md_pso1", "md_kobra", "md_saker"}}},
	{item_id = 2, unique_id = "bare", inventory_owner = "7", data = {attachments = {"md_schmidt_shortdot"}}},
	{item_id = 3, unique_id = "shortdot", data = {}},
	{item_id = 4, unique_id = "m4a1", inventory_owner = "7", data = {attachments = {"md_eotech"}}},
	{item_id = 5, unique_id = "mr96", inventory_owner = "7", data = {attachments = {"md_rmr"}}},
	{item_id = 6, unique_id = "zona_ak5c_isg", inventory_owner = "7",
		data = {attachments = {"md_eotech"}, cotzLegacyWeaponID = "gamma_ak5c_isg", cotzFinish = "gamma_ak5c_isg"}},
}
local characterData
util.TableToJSON = function(value) return value end
mysql.Select = function()
	local query = {Select = function() end, Where = function() end}
	function query:Callback(callback) self.callback = callback end
	function query:Execute() self.callback({{data = {kept = true}}}) end

	return query
end
local update = mysql.Update
mysql.Update = function(self, tableName)
	local query = update(self, tableName)
	if tableName == "ix_characters" then
		function query:Execute() characterData = self.values.data end
	end

	return query
end
updates, deleted, queries, stored = {}, {}, {}, {}
ix.firearmMigration.ReplaceRemovedItemRows()
local fitted = updates[1].data.attachments
assert(fitted[1] == "md_cotz_ps01" and fitted[2] == "md_cotz_ekp8_02" and fitted[3] == "md_saker")
assert(updates[2].data.attachments[1] == "md_cotz_gee36", "the sight can still be detached")
assert(updates[3].unique_id == "attachment_gee36", "loose optics are swapped in place")
assert(updates[4].unique_id == "m16a4" and updates[4].data.attachments[1] == "md_cotz_eot")
assert(updates[6].unique_id == "zona_ak5c_isg" and updates[6].data.attachments[1] == "md_cotz_eot")
assert(updates[6].data.cotzLegacyWeaponID == nil and updates[6].data.cotzFinish == "gamma_ak5c_isg")
assert(characterData.kept and #characterData.cotzReturnedOptics == 1)
assert(characterData.cotzReturnedOptics[1] == "attachment_rmr")
assert(queries[1] == "UPDATE ix_characters SET money = COALESCE(money, 0) + 2520 WHERE id = 7", queries[1])

-- A server that already bought back its retired weapons still converts the new attachment aliases.
updates, queries = {}, {}
rows = {
	{item_id = 6, unique_id = "gamma_optic_0kp2", data = {attachmentFootprint = true, durability = 83}},
	{item_id = 7, unique_id = "gamma_optic_0kp2", data = {durability = 82}},
	{item_id = 8, unique_id = "attachment_0kp2", data = {cotzAttachmentFootprint = {2, 1}}},
}
ix.firearmMigration.ReplaceRemovedItemRows()
assert(updates[6].unique_id == "attachment_0kp2" and updates[6].data.cotzAttachmentFootprint[1] == 2)
assert(updates[7].unique_id == "attachment_0kp2" and updates[7].data.cotzAttachmentFootprint[1] == 1)
assert(updates[6].data.durability == 83 and updates[7].data.durability == 82)
assert(not updates[8] and #queries == 0, "rows already moved to the registry stay intact")

local room, added = 1, {}
local owedData = {cotzReturnedOptics = {"gamma_optic_zf3x", "gamma_optic_d0cter"}}
local returning = {
	GetData = function(_, key) return owedData[key] end,
	SetData = function(_, key, value) owedData[key] = value end,
	GetInventory = function()
		return {Add = function(_, id)
			if room == 0 then return false end
			room = room - 1
			added[#added + 1] = id

			return true
		end}
	end,
}
local client = {Notify = function() end}
ix.firearmMigration.ReturnOptics(client, returning)
assert(added[1] == "attachment_gee36" and owedData.cotzReturnedOptics[1] == "gamma_optic_d0cter")
room = 1
ix.firearmMigration.ReturnOptics(client, returning)
assert(added[2] == "attachment_d0cter" and owedData.cotzReturnedOptics == nil)
