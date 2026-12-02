AddCSLuaFile()
include("weapons/cw_cotz_gamma_abakan_n/shared.lua")

SWEP.PrintName = "AN-94"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "5.45x39MM"
SWEP.FireModes = {"2burst", "semi", "auto"}
SWEP.Primary.Automatic = true

SWEP.Damage = 75
SWEP.Shots = 1
SWEP.FireDelay = 0.03333333
SWEP.Recoil = 1.1
SWEP.SpeedDec = 25
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.14
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.8
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007

function SWEP:IndividualThink()
	local burst = self.FireMode == "2burst"
	self.FireDelay = burst and 0.03333333 or 0.1
	self.Recoil = burst and 0.8 or 1.6
end
