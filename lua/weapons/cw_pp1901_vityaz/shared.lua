AddCSLuaFile()
include("weapons/cw_cotz_gamma_vityaz/shared.lua")

SWEP.PrintName = "PP-19-01 'Vityaz'"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 53
SWEP.Shots = 1
SWEP.FireDelay = 0.075
SWEP.Recoil = 1.25
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.015
SWEP.HipSpread = 0.065
SWEP.VelocitySensitivity = 2
SWEP.MaxSpreadInc = 0.06
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
