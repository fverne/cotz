AddCSLuaFile()
include("weapons/cw_cotz_gamma_ak103/shared.lua")

SWEP.PrintName = "AK-103"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "7.62x39MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 87
SWEP.Shots = 1
SWEP.FireDelay = 0.08
SWEP.Recoil = 1.4
SWEP.SpeedDec = 25
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.1
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.09
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
