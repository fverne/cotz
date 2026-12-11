AddCSLuaFile()
include("weapons/cw_cotz_gamma_sig552/shared.lua")

SWEP.PrintName = "SIG SG 550"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "5.56x45MM"
SWEP.FireModes = {"auto", "3burst", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 75
SWEP.Shots = 1
SWEP.FireDelay = 0.0857143
SWEP.Recoil = 1.2
SWEP.SpeedDec = 20
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.1
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.09
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
