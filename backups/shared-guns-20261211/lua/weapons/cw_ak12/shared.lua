AddCSLuaFile()
include("weapons/cw_cotz_gamma_ak12_m1/shared.lua")

SWEP.PrintName = "AK-12"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "5.45x39MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 81
SWEP.Shots = 1
SWEP.FireDelay = 0.092307692307692
SWEP.Recoil = 1.2
SWEP.SpeedDec = 25
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.11
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.10
SWEP.SpreadPerShot = 0.01
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
