AddCSLuaFile()
include("weapons/cw_cotz_gamma_thompson_1921/shared.lua")

SWEP.PrintName = "Thompson Model 1921"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 50
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = ".45 ACP"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 70
SWEP.Shots = 1
SWEP.FireDelay = 60 / 750
SWEP.Recoil = 1.15
SWEP.SpeedDec = 10
SWEP.AimSpread = 0.016
SWEP.HipSpread = 0.046
SWEP.VelocitySensitivity = 0.4
SWEP.MaxSpreadInc = 0.05
SWEP.SpreadPerShot = 0.013
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
SWEP.CanRestOnObjects = true
