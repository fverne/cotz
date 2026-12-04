AddCSLuaFile()
include("weapons/cw_cotz_gamma_fal_sa58_osw/shared.lua")

SWEP.PrintName = "SA-58 OSW"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "7.62x51MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 130
SWEP.Shots = 1
SWEP.FireDelay = 0.0923077
SWEP.Recoil = 1.5
SWEP.SpeedDec = 30
SWEP.AimSpread = 0.004
SWEP.HipSpread = 0.13
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.1
SWEP.SpreadPerShot = 0.014
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
