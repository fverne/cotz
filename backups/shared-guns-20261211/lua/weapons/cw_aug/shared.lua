AddCSLuaFile()
include("weapons/cw_cotz_gamma_aug/shared.lua")

SWEP.PrintName = "Steyr AUG"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "5.56x45MM"
SWEP.FireModes = {"auto", "3burst", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 78
SWEP.Shots = 1
SWEP.FireDelay = 0.0882353
SWEP.Recoil = 1.1
SWEP.SpeedDec = 25
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.09
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.10
SWEP.SpreadPerShot = 0.01
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
