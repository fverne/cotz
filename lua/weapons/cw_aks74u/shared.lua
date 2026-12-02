AddCSLuaFile()
include("weapons/cw_cotz_gamma_ak74u/shared.lua")

SWEP.PrintName = "AKs-74u"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "5.45x39MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 70
SWEP.Shots = 1
SWEP.FireDelay = 0.092307692307692
SWEP.Recoil = 1.6
SWEP.SpeedDec = 10
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.08
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.05
SWEP.SpreadPerShot = 0.01
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
