AddCSLuaFile()
include("weapons/cw_cotz_gamma_pkm_siber/shared.lua")

SWEP.PrintName = "PKM"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 100
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "7.62x54MMR"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 180
SWEP.Shots = 1
SWEP.FireDelay = 0.0923
SWEP.Recoil = 1.6
SWEP.SpeedDec = 40
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.14
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.07
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
