AddCSLuaFile()
include("weapons/cw_cotz_gamma_l85_m2/shared.lua")

SWEP.PrintName = "L85"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "5.56x45MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 80
SWEP.Shots = 1
SWEP.FireDelay = 0.0882353
SWEP.Recoil = 1.15
SWEP.SpeedDec = 20
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.10
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.12
SWEP.SpreadPerShot = 0.01
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
