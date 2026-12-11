AddCSLuaFile()
include("weapons/cw_cotz_zona_eft_obrez/shared.lua")

SWEP.PrintName = "Mercenary Malfunction"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "7.62x54MMR"
SWEP.FireModes = {"bolt"}
SWEP.Primary.Automatic = true

SWEP.Damage = 210
SWEP.Shots = 1
SWEP.FireDelay = 60/50
SWEP.Recoil = 3.8
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.010
SWEP.HipSpread = 0.045
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.5
SWEP.SpreadPerShot = 0.025
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005
