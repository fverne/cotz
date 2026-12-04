AddCSLuaFile()
include("weapons/cw_cotz_gamma_sv98/shared.lua")

SWEP.PrintName = "SV-98"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 10
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "7.62x54MMR"
SWEP.FireModes = {"bolt"}
SWEP.Primary.Automatic = false

SWEP.Damage = 210
SWEP.Shots = 1
SWEP.FireDelay = 1.7142857
SWEP.Recoil = 6
SWEP.SpeedDec = 25
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.1
SWEP.VelocitySensitivity = 12
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.1
SWEP.WearEffect = 0.05
