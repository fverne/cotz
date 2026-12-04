AddCSLuaFile()
include("weapons/cw_cotz_gamma_uzi_mini/shared.lua")

SWEP.PrintName = "IMI Mini Uzi"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 32
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 46
SWEP.Shots = 1
SWEP.FireDelay = 0.0631579
SWEP.Recoil = 1.4
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.085
SWEP.VelocitySensitivity = 1
SWEP.MaxSpreadInc = 0.07
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
