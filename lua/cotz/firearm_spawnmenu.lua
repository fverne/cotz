local catalogue = {}
local weaponCategory = include("cotz_gamma/categories.lua")

local BALANCE_FIELDS = {
	"Damage", "Shots", "AmmoPerShot", "FireDelay", "FireModeDelays", "FireModes",
	"AimSpread", "HipSpread", "ClumpSpread", "Recoil", "VelocitySensitivity",
	"MaxSpreadInc", "SpreadPerShot", "SpreadCooldown", "SpeedDec",
	"Chamberable", "ShotgunReload", "ReloadSpeed", "ReloadTime", "ReloadTime_Empty",
	"ReloadHalt", "ReloadHalt_Empty", "ReloadStartTime", "InsertShellTime", "ReloadFinishWait",
	"DeployTime", "DeployReadyTime", "DeployTime_Empty", "HolsterTime", "GlobalDelayOnShoot",
	"DurabilityDamage", "WearDamage", "WearEffect", "MuzzleVelocity", "AnomalyProjectileVelocity",
	"CotzFixedScope", "AimMobilitySpreadMod", "WaitForReloadAfterFiring", "BurstCooldownMul",
	"PrimaryAttack", "FireBullet", "SecondaryAttack", "IndividualThink",
}
local PRIMARY_FIELDS = {"Ammo", "ClipSize", "DefaultClip", "Automatic"}
local ITEM_FIELDS = {
	"price", "width", "height", "unloadedweight", "bulletweight", "weaponCategory", "validAttachments",
	"canAttach", "canRepair",
}

local function sameValue(first, second)
	if first == second then return true end
	if not istable(first) or not istable(second) then return false end

	for key, value in pairs(first) do
		if not sameValue(value, second[key]) then return false end
	end
	for key in pairs(second) do
		if first[key] == nil then return false end
	end

	return true
end

local function attachmentChoices(weapon)
	local choices = {}
	for key, slot in pairs(weapon.Attachments or {}) do
		if istable(slot) and slot.atts then choices[key] = slot.atts end
	end

	return choices
end

local function sameStats(first, second)
	for _, field in ipairs(BALANCE_FIELDS) do
		if not sameValue(first[field], second[field]) then return false end
	end
	for _, field in ipairs(PRIMARY_FIELDS) do
		if first.Primary[field] ~= second.Primary[field] then return false end
	end

	return sameValue(attachmentChoices(first), attachmentChoices(second))
end

local function getCategory(weapon, class)
	if string.StartWith(class, "cw_cotz_zona_") then return "ZONA Weapons" end
	if weapon.CotzGammaHands or string.StartWith(class, "cw_cotz_gamma_") then return "GAMMA Weapons" end
	if weapon.Category == "Anomaly Reskins" then return weapon.Category end
	if string.StartWith(class, "cw_anomaly_") then return "Anomaly Weapons" end
	if weapon.Category == "STALKER Weapons" then return weapon.Category end
end

function catalogue.GetCategory(weapon, class)
	local category = getCategory(weapon, class)
	local ammo = weapon.Primary and weapon.Primary.Ammo
	if not category or not weapon.CW20Weapon or not ammo or ammo == "none" then return end

	return weaponCategory(ammo, category)
end

local function sameEntry(first, second)
	if first.item and second.item then
		if first.weapon.WorldModel ~= second.weapon.WorldModel then return false end
		for _, field in ipairs(ITEM_FIELDS) do
			if not sameValue(first.item[field], second.item[field]) then return false end
		end
	end

	return sameStats(first.weapon, second.weapon)
end

-- Entries arrive in display preference order. Only compare definitions that share a world model.
function catalogue.FindDuplicates(entries)
	local duplicates, byModel = {}, {}
	for _, entry in ipairs(entries) do
		local model = string.lower(entry.model)
		local variants = byModel[model] or {}
		for _, other in ipairs(variants) do
			if sameEntry(entry, other) then
				duplicates[entry.id] = true
				break
			end
		end
		if not duplicates[entry.id] then
			variants[#variants + 1] = entry
			byModel[model] = variants
		end
	end

	return duplicates
end

return catalogue
