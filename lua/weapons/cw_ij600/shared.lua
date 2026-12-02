AddCSLuaFile()
include("weapons/cw_cotz_gamma_toz106_m1/shared.lua")

SWEP.PrintName = "TOZ-106"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 4
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = ".45 ACP -41-"
SWEP.FireModes = {"bolt"}
SWEP.Primary.Automatic = false
SWEP.Chamberable = false

SWEP.Damage = 30
SWEP.Shots = 5
SWEP.FireDelay = 0.08
SWEP.Recoil = 3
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
