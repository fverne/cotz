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
	deagle44 = "taurusragingbull",
	gamma_knife1 = "knife1",
	gamma_knife2 = "knife2",
	gamma_knife3 = "knife3",
	gamma_knife4 = "knife4",
	gamma_knife5 = "knife5",
	gamma_knife6 = "knife6",
	gamma_knife7 = "knife7",
	gamma_knife8 = "knife8",
	beretta_m9a3 = "m9a3",
	grizzly_winmag = "grizzly",
	m4a1_burst = "m16a4",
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
	weapon_barrel_deagle44 = "weapon_barrel_taurusragingbull",
	weapon_barrel_lax410 = "weapon_barrel_lax410s",
	weapon_barrel_mp27 = "weapon_barrel_toz106",
	weapon_barrel_rem870ae = "weapon_barrel_mossberg500",
	weapon_barrel_saigasemi = "weapon_barrel_sks",
	weapon_receiver_deagle44 = "weapon_receiver_taurusragingbull",
	weapon_receiver_lax410 = "weapon_receiver_lax410s",
	weapon_receiver_mp27 = "weapon_receiver_toz106",
	weapon_receiver_rem870ae = "weapon_receiver_mossberg500",
	weapon_receiver_saigasemi = "weapon_receiver_sks",
	-- Old guns still on their master models, merged into their GAMMA/ZONA equivalent with their workshop
	-- parts (2026-12-10).
	mp18 = "zona_mp18",
	obrez = "zona_eft_obrez",
	ptrs = "zona_m82a2",
	ruger1022 = "zona_eft_saiga9",
	stoegerdd = "zona_mp43_long",
	stoegerddshort = "zona_mp43",
	tkpd = "zona_eft_ak50",
	weapon_barrel_mp18 = "weapon_barrel_zona_mp18",
	weapon_barrel_obrez = "weapon_barrel_zona_eft_obrez",
	weapon_barrel_ptrs = "weapon_barrel_zona_m82a2",
	weapon_barrel_ruger1022 = "weapon_barrel_zona_eft_saiga9",
	weapon_barrel_stoegerdd = "weapon_barrel_zona_mp43_long",
	weapon_barrel_stoegerddshort = "weapon_barrel_zona_mp43",
	weapon_barrel_tkpd = "weapon_barrel_zona_eft_ak50",
	weapon_receiver_mp18 = "weapon_receiver_zona_mp18",
	weapon_receiver_obrez = "weapon_receiver_zona_eft_obrez",
	weapon_receiver_ptrs = "weapon_receiver_zona_m82a2",
	weapon_receiver_ruger1022 = "weapon_receiver_zona_eft_saiga9",
	weapon_receiver_stoegerdd = "weapon_receiver_zona_mp43_long",
	weapon_receiver_stoegerddshort = "weapon_receiver_zona_mp43",
	weapon_receiver_tkpd = "weapon_receiver_zona_eft_ak50",
}

local AMMO_RENAMES = {
	["45acp41"] = "20x70",
	gamma_300winmag = "338lapua",
	gamma_300winmagap = "338lapuaap",
	gamma_300winmaghp = "338lapuahp",
	-- The PTRS and the ZONA .50 BMG rifles share 12.7x99 (2026-12-10); 14.5x114 is retired.
	["145x114"] = "127x99",
	["145x114ap"] = "127x99ap",
	["145x114hp"] = "127x99hp",
}

-- Retired GAMMA catalogue items use the representative with the same ammo and firing behavior.
local CATALOGUE_RENAMES = {
	gamma_abakan = "an94",
	gamma_ace21 = "gamma_ace52",
	gamma_adar2_15 = "rugermini14",
	gamma_aek_camo = "gamma_aek",
	gamma_aek_duty = "gamma_aek",
	gamma_ak104 = "gamma_ak104_alfa",
	gamma_ak12_custom = "gamma_ak12_m1",
	gamma_ak12_custom_556x45 = "gamma_ak12_m1_556x45",
	gamma_ak74 = "ak74",
	gamma_ak74_n = "ak74",
	gamma_ak74_n_556x45 = "gamma_ak74_556x45",
	gamma_ak74m_camo = "gamma_ak74m",
	gamma_ak74m_camo_556x45 = "gamma_ak74m_556x45",
	gamma_ak74u = "aks74u",
	gamma_akm_bas = "gamma_akm",
	gamma_akms_bas = "gamma_akms",
	gamma_aps_bas = "gamma_aps",
	gamma_beretta = "m9a3",
	gamma_beretta_alt = "m9a3",
	gamma_beretta_alt_9x18 = "gamma_beretta_9x18",
	gamma_beretta_modern = "m9a3",
	gamma_bizon = "pp19",
	gamma_colt1911 = "m1911",
	gamma_colt1911_duty = "m1911",
	gamma_colt1911_duty_full_auto = "gamma_colt1911_full_auto",
	gamma_colt1911_n = "m1911",
	gamma_colt1911_n_full_auto = "gamma_colt1911_full_auto",
	gamma_dvl10_m1 = "trg42",
	gamma_eft_rsh12_lazup_pl15 = "gamma_eft_rsh12",
	gamma_fal_sa58_osw = "sa58",
	gamma_fn57 = "fiveseven",
	gamma_fort17 = "fort17",
	gamma_fort_9x19 = "gamma_fort17_9x19",
	gamma_fort_snag = "fort17",
	gamma_fort_snag_9x19 = "gamma_fort17_9x19",
	gamma_g36k_rwap = "gamma_g36ka4_rwap",
	gamma_grot_short_tan = "gamma_grot_short",
	gamma_gsh18 = "fort17",
	gamma_gsh18_9x19 = "gamma_fort17_9x19",
	gamma_gsh18_custom = "fort17",
	gamma_gsh18_custom_9x19 = "gamma_fort17_9x19",
	gamma_hpsa = "brhp",
	gamma_ithacam37_mag = "ithaca37",
	gamma_k98 = "sako85",
	gamma_l85 = "l85",
	gamma_l85_m1 = "l85",
	gamma_l85_m2 = "l85",
	gamma_l85_m3 = "l85",
	gamma_l85_modern = "l85",
	gamma_lr300 = "lr300",
	gamma_lr300_camo = "lr300",
	gamma_m16 = "m16a4",
	gamma_m98b = "barrettm98b",
	gamma_mosin = "mosin",
	gamma_mp153 = "mp153",
	gamma_mp412 = "mp412",
	gamma_mp5_kurtz = "mp5k",
	gamma_mp9 = "mp9a1",
	gamma_pb = "rugermk3",
	gamma_pb_bas = "rugermk3",
	gamma_pb_bas_custom = "rugermk3",
	gamma_pkm = "gamma_pkm_siber",
	gamma_pkp = "gamma_pkp_siber",
	gamma_pl15 = "gamma_pl15_tan",
	gamma_pl15_lazup_pl15 = "gamma_pl15_tan",
	gamma_pl15_lazup_pl15_full_auto = "gamma_pl15_full_auto",
	gamma_pl15_pl15_scolaz = "gamma_pl15_tan",
	gamma_pl15_pl15_scolaz_full_auto = "gamma_pl15_full_auto",
	gamma_pl15_tan_full_auto = "gamma_pl15_full_auto",
	gamma_pl15_tan_lazup_pl15 = "gamma_pl15_tan",
	gamma_pl15_tan_lazup_pl15_full_auto = "gamma_pl15_full_auto",
	gamma_pl15_tan_pl15_scolaz = "gamma_pl15_tan",
	gamma_pl15_tan_pl15_scolaz_full_auto = "gamma_pl15_full_auto",
	gamma_pm = "makarov",
	gamma_pm_9x19 = "gamma_pm_custom_9x19",
	gamma_pm_actor = "makarov",
	gamma_pm_actor_9x19 = "gamma_pm_custom_9x19",
	gamma_pm_bas = "makarov",
	gamma_pm_bas_9x19 = "gamma_pm_custom_9x19",
	gamma_pm_bas_actor = "makarov",
	gamma_pm_bas_actor_9x19 = "gamma_pm_custom_9x19",
	gamma_pm_bas_custom = "makarov",
	gamma_pm_bas_custom_9x19 = "gamma_pm_custom_9x19",
	gamma_pm_custom = "makarov",
	gamma_pm_custom_lazup_pl15 = "makarov",
	gamma_pm_custom_lazup_pl15_9x19 = "gamma_pm_custom_9x19",
	gamma_ppsh41 = "ppsh",
	gamma_saiga12s = "saiga12s",
	gamma_scar_new = "gamma_scar_siber",
	gamma_scar_siber_black = "gamma_scar_siber",
	gamma_scar_siber_m1 = "gamma_scar_siber",
	gamma_scar_siber_m1_black = "gamma_scar_siber",
	gamma_scar_siber_m2 = "gamma_scar_siber",
	gamma_sig220 = "gamma_sig220_n",
	gamma_sig220_n_u2p2g0r = "gamma_sig220_u2p2g0r",
	gamma_sig220_n_upg220 = "gamma_sig220_n",
	gamma_sig220_upg220 = "gamma_sig220_n",
	gamma_sig226 = "brhp",
	gamma_sig226_226sig_kit = "brhp",
	gamma_sig550_camo = "sg550",
	gamma_sig552 = "sg550",
	gamma_spas12_custom = "gamma_spas12",
	gamma_spas12_nimble = "gamma_spas12",
	gamma_sr2_veresk = "sr2",
	gamma_sv98 = "sv98",
	gamma_svd_m1 = "svd",
	gamma_svt40 = "svt40",
	gamma_svu_alt = "gamma_svu",
	gamma_toz34_obrez = "toz34short",
	gamma_tt33 = "tokarev",
	gamma_tt33_lazup_pl15 = "tokarev",
	gamma_tt33_modern = "tokarev",
	gamma_tt33_modern_tt_upgr_kit = "tokarev",
	gamma_ump45 = "gamma_ump45_custom",
	gamma_usas12 = "gamma_raptr",
	gamma_val = "asval",
	gamma_val_modern = "asval",
	gamma_val_tac = "asval",
	gamma_vintorez = "gamma_vintorez_n1",
	gamma_vintorez_m2 = "gamma_vintorez_m1",
	gamma_vintorez_n1_full_auto = "gamma_vintorez_full_auto",
	gamma_vityaz = "pp1901vityaz",
	gamma_vssk = "vssk",
	gamma_vz61_alt = "gamma_vz61",
	gamma_walther = "p99",
	gamma_walther_mod9 = "p99",
	gamma_walther_p99 = "p99",
	gamma_walther_p99_mod9 = "p99",
	gamma_winchester1873 = "winchester1873",
	gamma_wpn_9a91 = "9a91",
}

local SMALLER_MAGAZINES = {
	gamma_adar2_15 = true,
	gamma_ak12_custom = true,
	gamma_ak12_custom_556x45 = true,
	gamma_sig220_n_upg220 = true,
	gamma_sig220_upg220 = true,
	gamma_tt33_modern_tt_upgr_kit = true,
}

-- Renamed guns of another calibre: their stored rounds are unloaded as the old calibre on next equip.
local CONVERTED_AMMO = {
	ruger1022 = ".22LR",
	tkpd = "9.3x64MM",
}

local ATTACHMENTS = include("cotz/attachment_registry.lua")
local RENAME_TABLES = {SUPERSEDED_IDS, INTERIM_IDS, RENAMES, AMMO_RENAMES, CATALOGUE_RENAMES}
local ORIGINAL_IDS = {}
for oldID, newID in pairs(RENAMES) do
	ORIGINAL_IDS[newID] = oldID
end

-- Guns that were removed, and the former M4A1 item that is the M16A4 again. Unlike the renames above, these are
-- converted a single time, so a later item may reuse an old ID. Owned copies of removed guns are bought back
-- instead (see BUYBACKS); this table still covers vendor stock, pending rewards and the dropped-item pool.
-- fromAmmo marks a stored load of a calibre the new gun does not take; clip is set when the new magazine holds
-- fewer rounds than the old one.
local REPLACEMENTS = {
	dp28 = {id = "rpk16", fromAmmo = "7.62x54MMR"},
	kp31 = {id = "skorpion_9x19", clip = 20},
	lugerp08 = {id = "p99"},
	m1917 = {id = "tokarev", fromAmmo = ".45 ACP"},
	m4a1 = {id = "m16a4"},
	mateba = {id = "taurusragingbull"},
	mp40 = {id = "mp34", clip = 20},
	mr96 = {id = "mp412"},
	sw500 = {id = "deagle", fromAmmo = ".500 Magnum"},
	swmodel29 = {id = "taurusragingbull"},
	swr8 = {id = "mp412", clip = 6},
	taurusjudge = {id = "grizzly", fromAmmo = ".45 ACP"},
	w1895 = {id = "winchester1873", fromAmmo = "7.62x54MMR"},
}
local REPLACEMENT_FLAG = "firearmReplacements2026"

-- The removed definitions' prices and calibres, kept to pay owners what Gasket would have paid for them.
local BUYBACKS = {
	dp28 = {price = 35600, ammo = "7.62x54MMR", barrel = 180, receiver = 200},
	kp31 = {price = 9600, ammo = "9x19MM", barrel = 120, receiver = 135},
	lugerp08 = {price = 4250, ammo = "9x19MM", barrel = 60, receiver = 75},
	m1917 = {price = 850, ammo = ".45 ACP", barrel = 40, receiver = 50},
	mateba = {price = 14000, ammo = ".44 Magnum", barrel = 120, receiver = 135},
	mp40 = {price = 7200, ammo = "9x19MM", barrel = 90, receiver = 100},
	mr96 = {price = 8400, ammo = ".357 Magnum", barrel = 90, receiver = 100},
	sw500 = {price = 19000, ammo = ".500 Magnum", barrel = 150, receiver = 170},
	swmodel29 = {price = 12500, ammo = ".44 Magnum", barrel = 120, receiver = 135},
	swr8 = {price = 12000, ammo = ".357 Magnum", barrel = 120, receiver = 135},
	taurusjudge = {price = 6800, ammo = ".45 ACP", barrel = 120, receiver = 135},
	w1895 = {price = 17500, ammo = "7.62x54MMR", barrel = 60, receiver = 75},
}
local BUYBACK_SCALE = 0.3 -- Gasket's buyScale

-- Before the port, the buyback returned these retired optics separately from the gun's value.
local RETIRED_OPTICS = {
	md_rmr = true, md_reflex = true, md_kobra = true, md_microt1 = true, md_eotech = true, md_cmore = true,
	md_aimpoint = true, md_schmidt_shortdot = true, md_acog = true, md_pso1 = true, md_psothermal = true,
	md_nightforce_nxs = true, cw_anomaly_1p29 = true, cw_anomaly_mosin = true,
}
local RETURNED_OPTICS_KEY = "cotzReturnedOptics"

ix.firearmMigration = {}

function ix.firearmMigration.ResolveID(id)
	for _, renames in ipairs(RENAME_TABLES) do
		if renames[id] then return renames[id] end
	end

	return ATTACHMENTS.itemAliases[id] or id
end

function ix.firearmMigration.OriginalID(id)
	return ORIGINAL_IDS[id] or id
end

-- The weapon part IDs of each removed gun, pointed at the parts of its replacement.
local function replacementFor(id)
	local entry = REPLACEMENTS[id]
	if entry then return entry.id, entry end

	local prefix, weaponID = string.match(id, "^(weapon_%a+_)(.+)$")
	-- The former M4A1's parts already carry the M16A4 ID.
	if prefix and REPLACEMENTS[weaponID] and weaponID ~= "m4a1" then
		return prefix .. ix.firearmMigration.OriginalID(REPLACEMENTS[weaponID].id)
	end
end

-- Recover the specific sight a gun port fitted. An unsupported mount remains available for detaching.
function ix.firearmMigration.ConvertAttachments(uniqueID, data)
	if not data or not data.attachments then return false end

	local changed = false
	local item = ix.item.list[uniqueID]
	local aliases = ATTACHMENTS.weaponAliases[item and item.class or ATTACHMENTS.weaponItems[uniqueID]]
	for index, id in ipairs(data.attachments) do
		local replacement = aliases and aliases[id] or ATTACHMENTS.attachmentAliases[id]
		if replacement then
			data.attachments[index] = replacement
			changed = true
		end
	end

	return changed
end

-- Returns the replacement ID and updates the saved instance data for its ammunition, or nothing.
function ix.firearmMigration.Replace(id, data)
	local replacement, entry = replacementFor(id)
	if not replacement then return end

	local rounds = tonumber(data and data.ammo) or 0
	if entry and rounds > 0 then
		if entry.fromAmmo then
			data.convertedFromAmmo = entry.fromAmmo
		end
		if entry.clip and rounds > entry.clip then
			data.limitStoredAmmo = true
		end
	end

	return replacement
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
	for oldID, newID in SortedPairs(ATTACHMENTS.itemAliases) do
		if rows[oldID] ~= nil then
			if rows[newID] == nil then
				rows[newID] = rows[oldID]
			end
			rows[oldID] = nil
			changed = true
		end
	end

	return changed
end

if SERVER then
	local function resolveSavedItem(id, data)
		if SMALLER_MAGAZINES[id] and (tonumber(data and data.ammo) or 0) > 0 then
			data.limitStoredAmmo = true
		end
		if CONVERTED_AMMO[id] and (tonumber(data and data.ammo) or 0) > 0 then
			data.convertedFromAmmo = CONVERTED_AMMO[id]
		end

		return ix.firearmMigration.ResolveID(id)
	end

	local function remapRewards(rewards, replaceRemoved)
		local changed = false
		for _, reward in ipairs(rewards or {}) do
			local replacement = resolveSavedItem(reward.item, reward.data)
			if replaceRemoved then
				replacement = ix.firearmMigration.Replace(replacement, reward.data) or replacement
			end
			changed = ix.firearmMigration.ConvertAttachments(replacement, reward.data) or changed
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

	local function replaceStockKeys(rows)
		local replacements = {}
		for id in pairs(rows) do
			replacements[id] = replacementFor(id)
		end
		for oldID, newID in pairs(replacements) do
			if rows[newID] == nil then
				rows[newID] = rows[oldID]
			end
			rows[oldID] = nil
		end

		return next(replacements) ~= nil
	end

	function ix.firearmMigration.MigrateCharacter(character)
		reconcileMTS255Loadout(character)
		local replaceRemoved = not character:GetData(REPLACEMENT_FLAG)

		local stock = table.Copy(character:GetVendorStock())
		local stockChanged = false
		for _, rows in pairs(stock) do
			if ix.firearmMigration.RemapKeys(rows) then
				stockChanged = true
			end
			if replaceRemoved and replaceStockKeys(rows) then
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
				if remapRewards(choice.items, replaceRemoved) then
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
			if remapRewards(workshop.pending, replaceRemoved) then
				character:SetData("weaponWorkshop", workshop)
			end
		end

		local record = ix.progression.GetCharacterProgression(character)
		local progressionChanged = false
		for _, line in pairs(record.lines) do
			if remapRewards(line.pendingRewards, replaceRemoved) then
				progressionChanged = true
			end
		end
		if progressionChanged then
			ix.progression.SetCharacterProgression(character, record)
		end

		if replaceRemoved then
			character:SetData(REPLACEMENT_FLAG, true)
		end
	end

	-- The dropped-item pool is saved per map, so its one-time conversion is flagged per map too.
	function ix.firearmMigration.MigrateDroppedItems(items)
		local replaceRemoved = not ix.data.Get(REPLACEMENT_FLAG)
		for _, item in ipairs(items) do
			item[1] = resolveSavedItem(item[1], item[2])
			if replaceRemoved then
				item[2] = item[2] or {}
				item[1] = ix.firearmMigration.Replace(item[1], item[2]) or item[1]
			end
			ix.firearmMigration.ConvertAttachments(item[1], item[2])
		end
		if replaceRemoved then
			ix.data.Set(REPLACEMENT_FLAG, true)
		end
	end

	local function itemPrice(uniqueID)
		local item = uniqueID and ix.item.list[uniqueID]

		return item and item.price or 0
	end

	local function loadedAmmoValue(data, calibre)
		local rounds = tonumber(data.ammo) or 0
		if rounds <= 0 then return 0 end

		if data.ammoRechamber then
			calibre = data.ammoRechamber.ammotypeName
		end
		local subtype = string.upper(data.ammoType or "")
		local alternate = ix.weapontables.ammosubtypes and ix.weapontables.ammosubtypes[subtype]
		if alternate and alternate.ammo and calibre == alternate.baseAmmo then
			calibre = alternate.ammo
			subtype = ""
		end

		local ammoType = ix.weapontables.ammotypes[(string.gsub(calibre, " %-%w+%-$", ""))]
		if not ammoType then return 0 end

		local box = ix.item.list[ammoType.uID .. string.lower(subtype)] or ix.item.list[ammoType.uID]
		if not box then return 0 end

		return box.price * rounds / box.ammoAmount
	end

	-- What Gasket would pay for a removed gun or one of its parts, or nothing for any other item.
	-- Loaded rounds and fitted suppressors leave with the gun, so they are paid for at the same rate.
	function ix.firearmMigration.BuybackValue(id, data)
		local kind, weaponID = string.match(id, "^weapon_(%a+)_(.+)$")
		local buyback = BUYBACKS[weaponID or id]
		if not buyback then return end

		if kind then
			return buyback[kind] and math.floor(buyback[kind] * BUYBACK_SCALE)
		end

		local condition = math.Clamp(data.durability or 100, 5, 100) / 100
		local total = math.floor(buyback.price * condition * BUYBACK_SCALE)
		for _, attachmentID in ipairs(data.attachments or {}) do
			-- Retired optics have no definition any more; their replacements are handed back instead.
			local canonical = ATTACHMENTS.attachmentAliases[attachmentID] or attachmentID
			local attachment = not RETIRED_OPTICS[attachmentID] and ix.weapontables.attachments[canonical]
			total = total + math.floor(itemPrice(attachment and attachment.uID) * BUYBACK_SCALE)
		end

		return total + math.floor(loadedAmmoValue(data, buyback.ammo) * BUYBACK_SCALE)
	end

	-- The inventory's owner, or for shared storage and the floor, the last character to handle the item.
	local function rowOwner(row)
		local inventoryOwner = tonumber(row.inventory_owner)
		if inventoryOwner and inventoryOwner > 0 then return inventoryOwner end

		local itemOwner = tonumber(row.character_id)
		if itemOwner and itemOwner > 0 then return itemOwner end
	end

	local function buyBackRow(row, owner, value)
		mysql:RawQuery(string.format("UPDATE ix_characters SET money = COALESCE(money, 0) + %d WHERE id = %d",
			value, owner))

		local query = mysql:Delete("ix_items")
			query:Where("item_id", row.item_id)
		query:Execute()

		print(string.format("[firearm buyback] character %d paid %d RU for %s (item %s)",
			owner, value, row.unique_id, row.item_id))
	end

	local function owe(owed, owner, id)
		owed[owner] = owed[owner] or {}
		local attachment = ATTACHMENTS.attachments[ATTACHMENTS.attachmentAliases[id]]
		table.insert(owed[owner], attachment.uID)
	end

	local function convertItemRow(row, owed, replaceRemoved)
		local data = util.JSONToTable(row.data or "") or {}
		local owner = rowOwner(row)
		local value = replaceRemoved and ix.firearmMigration.BuybackValue(row.unique_id, data)
		if value then
			if not owner then return end

			for _, id in ipairs(data.attachments or {}) do
				if RETIRED_OPTICS[id] then owe(owed, owner, id) end
			end
			buyBackRow(row, owner, value)

			return
		end

		local uniqueID = ATTACHMENTS.itemAliases[row.unique_id]
			or (replaceRemoved and row.unique_id == "m4a1" and REPLACEMENTS.m4a1.id)
			or row.unique_id
		local dataChanged = ix.firearmMigration.ConvertAttachments(uniqueID, data)
		local footprint = ATTACHMENTS.footprints[row.unique_id]
		if footprint then
			data.cotzAttachmentFootprint = footprint[data.attachmentFootprint and 1 or 2]
			dataChanged = true
		end
		if uniqueID == row.unique_id and not dataChanged then return end

		local query = mysql:Update("ix_items")
			query:Update("unique_id", uniqueID)
		if dataChanged then
				query:Update("data", util.TableToJSON(data))
			end
			query:Where("item_id", row.item_id)
		query:Execute()
	end

	-- Optics are saved on the character row and handed over once its inventory is loaded.
	local function saveOwedOptics(owner, optics)
		local query = mysql:Select("ix_characters")
			query:Select("data")
			query:Where("id", owner)
			query:Callback(function(rows)
				if not rows or not rows[1] then return end

				local data = util.JSONToTable(rows[1].data or "") or {}
				data[RETURNED_OPTICS_KEY] = table.Add(data[RETURNED_OPTICS_KEY] or {}, optics)

				local update = mysql:Update("ix_characters")
					update:Update("data", util.TableToJSON(data))
					update:Where("id", owner)
				update:Execute()
				print(string.format("[firearm buyback] character %d is owed %s", owner, table.concat(optics, ", ")))
			end)
		query:Execute()
	end

	local function convertItemRows(rows, replaceRemoved)
		local owed = {}
		for _, row in ipairs(rows or {}) do
			convertItemRow(row, owed, replaceRemoved)
		end
		for owner, optics in pairs(owed) do
			saveOwedOptics(owner, optics)
		end
		if replaceRemoved then
			ix.data.Set(REPLACEMENT_FLAG .. "Items", true, false, true)
		end
	end

	-- Hands over optics owed from the conversion. Whatever does not fit is tried again on the next load.
	function ix.firearmMigration.ReturnOptics(client, character)
		local optics = character:GetData(RETURNED_OPTICS_KEY)
		if not optics then return end

		local inventory = character:GetInventory()
		local waiting = {}
		for _, uniqueID in ipairs(optics) do
			if not inventory:Add(ix.firearmMigration.ResolveID(uniqueID)) then
				waiting[#waiting + 1] = uniqueID
			end
		end
		character:SetData(RETURNED_OPTICS_KEY, #waiting > 0 and waiting or nil)

		if #waiting > 0 then
			client:Notify("Make room in your inventory and rejoin to collect your remaining optics.")
		else
			client:Notify("Your old optics have been exchanged. The replacements are in your inventory.")
		end
	end

	function ix.firearmMigration.ReplaceRemovedItemRows()
		local replaceRemoved = not ix.data.Get(REPLACEMENT_FLAG .. "Items", false, false, true)
		local ids = {}
		if replaceRemoved then
			ids[#ids + 1] = "'m4a1'"
			for id in SortedPairs(BUYBACKS) do
				ids[#ids + 1] = "'" .. id .. "'"
				ids[#ids + 1] = "'weapon_barrel_" .. id .. "'"
				ids[#ids + 1] = "'weapon_receiver_" .. id .. "'"
			end
		end
		for id in SortedPairs(ATTACHMENTS.itemAliases) do
			ids[#ids + 1] = "'" .. id .. "'"
		end

		mysql:RawQuery("SELECT item_id, unique_id, data, character_id, (SELECT character_id FROM ix_inventories"
			.. " WHERE ix_inventories.inventory_id = ix_items.inventory_id) AS inventory_owner FROM ix_items"
			.. " WHERE unique_id IN (" .. table.concat(ids, ", ") .. ") OR data LIKE '%\"attachments\"%'",
			function(rows)
				convertItemRows(rows, replaceRemoved)
			end)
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
		-- Use the old ID to mark loads that may exceed their new capacity. Update data first for MySQL.
		local smaller = {}
		for oldID in SortedPairs(SMALLER_MAGAZINES) do
			smaller[#smaller + 1] = "'" .. oldID .. "'"
		end
		local prefix = "'{\"limitStoredAmmo\":true,'"
		local withLimit = mysql.module == "sqlite" and prefix .. " || SUBSTR(data, 2)"
			or "CONCAT(" .. prefix .. ", SUBSTR(data, 2))"
		local loaded = " AND data LIKE '{\"%' AND data LIKE '%\"ammo\"%' THEN "
		local dataCases = {"WHEN unique_id IN (" .. table.concat(smaller, ", ") .. ")" .. loaded .. withLimit}
		-- Mark loads of a renamed gun's old calibre, to be unloaded on next equip.
		for oldID, ammo in SortedPairs(CONVERTED_AMMO) do
			local marker = "'{\"convertedFromAmmo\":\"" .. ammo .. "\",'"
			local withAmmo = mysql.module == "sqlite" and marker .. " || SUBSTR(data, 2)"
				or "CONCAT(" .. marker .. ", SUBSTR(data, 2))"
			dataCases[#dataCases + 1] = "WHEN unique_id = '" .. oldID .. "'" .. loaded .. withAmmo
		end
		local dataUpdate = "data = CASE " .. table.concat(dataCases, " ") .. " ELSE data END"
		mysql:RawQuery("UPDATE ix_items SET " .. dataUpdate .. ", unique_id = CASE unique_id " .. table.concat(cases, " ")
			.. " END WHERE unique_id IN (" .. table.concat(ids, ", ") .. ")")
		ix.firearmMigration.ReplaceRemovedItemRows()
	end
end
