AddCSLuaFile()
include("weapons/cw_cotz_gamma_toz106_m1/shared.lua")

SWEP.PrintName = "TOZ-106"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 4
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "20x70MM"
SWEP.FireModes = {"bolt"}
SWEP.Primary.Automatic = false
SWEP.Chamberable = true

SWEP.Damage = 30
SWEP.Shots = 5
SWEP.FireDelay = 0.7
SWEP.Recoil = 4.5
SWEP.SpeedDec = 10
SWEP.AimSpread = 0.006
SWEP.HipSpread = 0.06
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.ClumpSpread = 0.008
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005
SWEP.CanRestOnObjects = false
