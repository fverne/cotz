AddCSLuaFile()
include("weapons/cw_cotz_gamma_p90/shared.lua")

SWEP.PrintName = "FN P90"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 50
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "5.7x28MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 80
SWEP.Shots = 1
SWEP.FireDelay = 0.0666667
SWEP.Recoil = 1.2
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.015
SWEP.HipSpread = 0.1
SWEP.VelocitySensitivity = 1
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
