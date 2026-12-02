AddCSLuaFile()
include("weapons/cw_cotz_gamma_ump45/shared.lua")

SWEP.PrintName = "H&K UMP"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 25
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = ".45 ACP"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 68
SWEP.Shots = 1
SWEP.FireDelay = 0.1
SWEP.Recoil = 1.3
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.015
SWEP.HipSpread = 0.085
SWEP.VelocitySensitivity = 2
SWEP.MaxSpreadInc = 0.07
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
