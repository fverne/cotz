local RENAMES = {
	akm = "akms",
	an94k = "an94",
	ar159mm = "udp9",
	beretta92 = "m9a3",
	fnfal = "sa58",
	fort12 = "fort17",
	gamma_ithacam37_stakeout_20x70 = "gamma_ithacam37_stakeout_410",
	glock18 = "glock19",
	ij600 = "toz106_m1",
	l115 = "awsm",
	lax410s = "mts255",
	m16a4 = "m4a1",
	m1911chic = "grizzly",
	m1928 = "thompson1921",
	m3super90 = "mp133",
	mac11 = "mac10",
	mossberg500 = "remington870",
	mp5 = "mp5a3",
	rk95 = "ak103",
	rpk = "rpk16",
	saigasemi545 = "sks_545",
	sg552 = "sg550",
	sten = "uzi_micro",
	sterling = "uzi_mini",
	striker = "protecta",
	svu = "svu_a",
}

local SUPERSEDED_IDS = {
	l85a2 = "famas",
	mp5k_auto = "uzi",
	mts255_3 = "mts255",
	sks_10 = "sks_545",
	rem870ae = "remington870",
	sks_20 = "sks",
	sks_762 = "sks",
	sr25 = "m14",
	toz106_410 = "toz106",
}

-- Earlier IDs and merged items that no longer have a separate workshop slot.
local INTERIM_IDS = {
	beretta_m9a3 = "m9a3",
	grizzly_winmag = "grizzly",
	m4a1_burst = "m4a1",
	winchester1300 = "toz194",
	an94_n = "an94",
	f2000_competitor = "f2000",
	g36c_specop = "g36c",
	glock17_bruder = "glock17",
	glock19_hornet = "glock19",
	l85a2_25 = "famas",
	lax410 = "mts255",
	m4a1_siber = "hk416",
	mts255_4 = "mts255",
	mp27 = "toz106",
	remington870_field = "remington870",
	sa58_aus = "sa58",
	saiga12_nerd = "saiga12",
	saigasemi = "sks",
	sks_molot = "sks",
	toz106_m1_410 = "toz106_m1",
	weapon_barrel_lax410 = "weapon_barrel_lax410s",
	weapon_barrel_mp27 = "weapon_barrel_toz106",
	weapon_barrel_rem870ae = "weapon_barrel_mossberg500",
	weapon_barrel_saigasemi = "weapon_barrel_sks",
	weapon_receiver_lax410 = "weapon_receiver_lax410s",
	weapon_receiver_mp27 = "weapon_receiver_toz106",
	weapon_receiver_rem870ae = "weapon_receiver_mossberg500",
	weapon_receiver_saigasemi = "weapon_receiver_sks",
}

local RENAME_TABLES = {SUPERSEDED_IDS, INTERIM_IDS, RENAMES}
local ORIGINAL_IDS = {}
for oldID, newID in pairs(RENAMES) do
	ORIGINAL_IDS[newID] = oldID
end

ix.firearmMigration = {}

function ix.firearmMigration.ResolveID(id)
	return SUPERSEDED_IDS[id] or INTERIM_IDS[id] or RENAMES[id] or id
end

function ix.firearmMigration.OriginalID(id)
	return ORIGINAL_IDS[id] or id
end

function ix.firearmMigration.RemapKeys(rows)
	local changed = false
	for _, renames in ipairs(RENAME_TABLES) do
		for oldID, newID in pairs(renames) do
			if rows[oldID] ~= nil then
				if rows[newID] == nil then
					rows[newID] = rows[oldID]
				end
				rows[oldID] = nil
				changed = true
			end
		end
	end

	return changed
end

if SERVER then
	local function remapRewards(rewards)
		local changed = false
		for _, reward in ipairs(rewards or {}) do
			local replacement = ix.firearmMigration.ResolveID(reward.item)
			if replacement ~= reward.item then
				reward.item = replacement
				changed = true
			end
		end

		return changed
	end

	local function reconcileMTS255Loadout(character)
		local inventory = character:GetInventory()
		if not inventory then return end

		local equipped, sidearm = {}, nil
		for _, item in pairs(inventory:GetItems(true)) do
			if item.weaponCategory == "secondary" and item:GetData("equip") then
				if item.uniqueID == "mts255" then
					equipped[#equipped + 1] = item
					if not sidearm or (sidearm.uniqueID == "mts255" and item.id < sidearm.id) then
						sidearm = item
					end
				else
					sidearm = item
				end
			end
		end
		for _, item in ipairs(equipped) do
			if item ~= sidearm then
				item:SetData("equip", false)
			end
		end
	end

	function ix.firearmMigration.MigrateCharacter(character)
		reconcileMTS255Loadout(character)

		local stock = table.Copy(character:GetVendorStock())
		local stockChanged = false
		for _, rows in pairs(stock) do
			if ix.firearmMigration.RemapKeys(rows) then
				stockChanged = true
			end
		end
		if stockChanged then
			character:SetVendorStock(stock)
		end

		local offers = table.Copy(character:GetData("taskRewardOffers", {}) or {})
		local offersChanged = false
		for _, offer in pairs(offers) do
			for _, choice in ipairs(offer.choices or {}) do
				if remapRewards(choice.items) then
					offersChanged = true
				end
			end
		end
		if offersChanged then
			character:SetData("taskRewardOffers", offers)
		end

		local workshop = character:GetData("weaponWorkshop")
		if workshop and workshop.pending then
			workshop = table.Copy(workshop)
			if remapRewards(workshop.pending) then
				character:SetData("weaponWorkshop", workshop)
			end
		end

		local record = ix.progression.GetCharacterProgression(character)
		local progressionChanged = false
		for _, line in pairs(record.lines) do
			if remapRewards(line.pendingRewards) then
				progressionChanged = true
			end
		end
		if progressionChanged then
			ix.progression.SetCharacterProgression(character, record)
		end
	end

	function ix.firearmMigration.MigrateDroppedItems(items)
		for _, item in ipairs(items) do
			item[1] = ix.firearmMigration.ResolveID(item[1])
		end
	end

	function Schema:DatabaseConnected()
		-- Helix creates the item table after this hook on fresh SQLite installs.
		if mysql.module == "sqlite" and not sql.TableExists("ix_items") then return end

		local ids, cases = {}, {}
		for _, renames in ipairs(RENAME_TABLES) do
			for oldID, newID in SortedPairs(renames) do
				ids[#ids + 1] = "'" .. oldID .. "'"
				cases[#cases + 1] = "WHEN '" .. oldID .. "' THEN '" .. newID .. "'"
			end
		end
		mysql:RawQuery("UPDATE ix_items SET unique_id = CASE unique_id " .. table.concat(cases, " ")
			.. " END WHERE unique_id IN (" .. table.concat(ids, ", ") .. ")")
	end
end
