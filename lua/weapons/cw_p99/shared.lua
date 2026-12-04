AddCSLuaFile()
include("weapons/cw_cotz_gamma_walther_p99/shared.lua")

SWEP.PrintName = "P99"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 16
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 60
SWEP.Shots = 1
SWEP.FireDelay = 0.08
SWEP.Recoil = 1.67
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.055
SWEP.VelocitySensitivity = 2
SWEP.MaxSpreadInc = 0.16
SWEP.SpreadPerShot = 0.02
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05
SWEP.CanRestOnObjects = false
