AddCSLuaFile()
include("weapons/cw_cotz_gamma_mp9/shared.lua")

SWEP.PrintName = "MP9a1"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 40
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 58
SWEP.Shots = 1
SWEP.FireDelay = 0.0545455
SWEP.Recoil = 1.3
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.015
SWEP.HipSpread = 0.065
SWEP.VelocitySensitivity = 1
SWEP.MaxSpreadInc = 0.07
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
