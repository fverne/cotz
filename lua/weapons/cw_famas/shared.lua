AddCSLuaFile()
include("weapons/cw_cotz_gamma_famas3/shared.lua")

SWEP.PrintName = "FAMAS"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 25
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "5.56x45MM"
SWEP.FireModes = {"auto", "3burst", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 78
SWEP.Shots = 1
SWEP.FireDelay = 0.075
SWEP.Recoil = 1.1
SWEP.SpeedDec = 25
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.1
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.1
SWEP.SpreadPerShot = 0.01
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
