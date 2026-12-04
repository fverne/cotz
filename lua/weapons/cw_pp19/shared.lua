AddCSLuaFile()
include("weapons/cw_cotz_gamma_bizon/shared.lua")

SWEP.PrintName = "PP19 'Bizon'"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 64
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x18MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 49
SWEP.Shots = 1
SWEP.FireDelay = 0.0923077
SWEP.Recoil = 1.2
SWEP.SpeedDec = 10
SWEP.AimSpread = 0.020
SWEP.HipSpread = 0.075
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.05
SWEP.SpreadPerShot = 0.009
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
