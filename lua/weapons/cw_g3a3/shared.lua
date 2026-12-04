AddCSLuaFile()
include("weapons/cw_cotz_gamma_fal_aus/shared.lua")

SWEP.PrintName = "SA-58 AUS"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "7.62x51MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 135
SWEP.Shots = 1
SWEP.FireDelay = 0.0888889
SWEP.Recoil = 1.7
SWEP.SpeedDec = 30
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.13
SWEP.VelocitySensitivity = 5
SWEP.MaxSpreadInc = 0.1
SWEP.SpreadPerShot = 0.012
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007

include("cotz_gamma/ammo.lua")(SWEP)
