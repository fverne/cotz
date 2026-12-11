AddCSLuaFile()
include("weapons/cw_cotz_gamma_m4a1_siber/shared.lua")

SWEP.PrintName = "M4A1"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "5.56x45MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 83
SWEP.Shots = 1
SWEP.FireDelay = 0.0779221
SWEP.Recoil = 1.4
SWEP.SpeedDec = 25
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.1
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.1
SWEP.SpreadPerShot = 0.008
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007

include("cotz_gamma/ammo.lua")(SWEP)
