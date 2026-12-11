AddCSLuaFile("cotz_gamma/ammo.lua")
AddCSLuaFile("cotz_gamma/categories.lua")

local applyAmmoVariants = include("cotz_gamma/ammo.lua")
local weaponCategory = include("cotz_gamma/categories.lua")

return function(weapon, source, config)
	local path = "weapons/" .. source .. "/shared.lua"
	AddCSLuaFile(path)
	include(path)

	weapon.PrintName = config.name
	if config.ammo then
		weapon.Primary.Ammo = config.ammo
		weapon.Category = weaponCategory(config.ammo)
		applyAmmoVariants(weapon)
	end

	if config.clip then
		if weapon.Primary.DefaultClip == weapon.Primary.ClipSize then
			weapon.Primary.DefaultClip = config.clip
		end
		weapon.Primary.ClipSize = config.clip
	end

	if config.fireDelay then
		weapon.FireDelay = config.fireDelay
	end

	if config.fireModes then
		weapon.FireModes = config.fireModes
	end

	if config.damage then
		weapon.Damage = config.damage
	end

	-- Damage and spread follow the original COTZ gun of the conversion's calibre and type
	-- (cotz_assets weapon-unification balance.py writes them where they differ from the base gun).
	local tuning = {
		shots = "Shots",
		hipSpread = "HipSpread",
		aimSpread = "AimSpread",
		velocitySensitivity = "VelocitySensitivity",
		maxSpread = "MaxSpreadInc",
		spreadPerShot = "SpreadPerShot",
		spreadCooldown = "SpreadCooldown",
		clumpSpread = "ClumpSpread",
	}
	for key, field in pairs(tuning) do
		if config[key] then
			weapon[field] = config[key]
		end
	end

	if config.ammo == "12 Gauge -SG-" then
		weapon.Shots = 1
		weapon.Damage = weapon.Damage * 6
		weapon.ClumpSpread = (weapon.ClumpSpread or 0) * 0.6
	end
end
