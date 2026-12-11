AddCSLuaFile()
include("weapons/cw_cotz_gamma_aek/shared.lua")

SWEP.PrintName = "AEK-971"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "5.45x39MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 78
SWEP.Shots = 1
SWEP.FireDelay = 0.0666666
SWEP.Recoil = 0.5
SWEP.SpeedDec = 20
SWEP.AimSpread = 0.008
SWEP.HipSpread = 0.09
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.10
SWEP.SpreadPerShot = 0.012
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
