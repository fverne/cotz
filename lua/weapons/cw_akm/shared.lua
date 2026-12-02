AddCSLuaFile()
include("weapons/cw_cotz_gamma_akms_alt/shared.lua")

SWEP.PrintName = "AKMS"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "7.62x39MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 83
SWEP.Shots = 1
SWEP.FireDelay = 0.1
SWEP.Recoil = 1.6
SWEP.SpeedDec = 20
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.13
SWEP.VelocitySensitivity = 8
SWEP.MaxSpreadInc = 0.11
SWEP.SpreadPerShot = 0.012
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
