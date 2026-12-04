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

	if config.aimSpread then
		weapon.AimSpread = config.aimSpread
	end

	if config.ammo == "12 Gauge -SG-" then
		weapon.Shots = 1
		weapon.Damage = weapon.Damage * 6
		weapon.ClumpSpread = (weapon.ClumpSpread or 0) * 0.6
	end
end
