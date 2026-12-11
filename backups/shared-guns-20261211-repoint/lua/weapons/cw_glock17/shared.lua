AddCSLuaFile()
include("weapons/cw_cotz_gamma_glock17_m1/shared.lua")

SWEP.PrintName = "Glock 17"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 17
SWEP.Primary.DefaultClip = 17
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 63
SWEP.Shots = 1
SWEP.FireDelay = 0.08
SWEP.Recoil = 1
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.02
SWEP.HipSpread = 0.05
SWEP.VelocitySensitivity = 2
SWEP.MaxSpreadInc = 0.08
SWEP.SpreadPerShot = 0.02
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05
SWEP.CanRestOnObjects = true
