AddCSLuaFile()
include("weapons/cw_cotz_gamma_mp5_kurtz/shared.lua")

SWEP.PrintName = "MP5k"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"auto", "3burst", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 46
SWEP.Shots = 1
SWEP.FireDelay = 0.06666
SWEP.Recoil = 1.6
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.065
SWEP.VelocitySensitivity = 2
SWEP.MaxSpreadInc = 0.1
SWEP.SpreadPerShot = 0.016
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
