AddCSLuaFile()
include("weapons/cw_cotz_gamma_pm/shared.lua")

SWEP.PrintName = "Makarov"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 8
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x18MM"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 47
SWEP.Shots = 1
SWEP.FireDelay = 0.1
SWEP.Recoil = 1.5
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.045
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.013
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05
SWEP.CanRestOnObjects = false
