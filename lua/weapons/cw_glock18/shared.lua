AddCSLuaFile()
include("weapons/cw_cotz_gamma_glock_modern/shared.lua")

SWEP.PrintName = "Glock 19"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 17
SWEP.Primary.DefaultClip = 17
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 55
SWEP.Shots = 1
SWEP.FireDelay = 60 / 1100
SWEP.Recoil = 1
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.05
SWEP.VelocitySensitivity = 1.5
SWEP.MaxSpreadInc = 0.08
SWEP.SpreadPerShot = 0.012
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05
SWEP.CanRestOnObjects = true
