AddCSLuaFile()
include("weapons/cw_cotz_gamma_beretta/shared.lua")

SWEP.PrintName = "Beretta M9A3"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 15
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 58
SWEP.Shots = 1
SWEP.FireDelay = 0.08
SWEP.Recoil = 1.1
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.02
SWEP.HipSpread = 0.05
SWEP.VelocitySensitivity = 2
SWEP.MaxSpreadInc = 0.075
SWEP.SpreadPerShot = 0.02
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05
SWEP.CanRestOnObjects = false
