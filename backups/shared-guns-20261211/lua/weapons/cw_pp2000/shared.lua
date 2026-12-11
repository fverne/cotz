AddCSLuaFile()
include("weapons/cw_cotz_gamma_pp2000/shared.lua")

SWEP.PrintName = "PP-2000"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 45
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 48
SWEP.Shots = 1
SWEP.FireDelay = 0.08571428571
SWEP.Recoil = 1.3
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.065
SWEP.VelocitySensitivity = 2
SWEP.MaxSpreadInc = 0.05
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
