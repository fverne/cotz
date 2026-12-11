AddCSLuaFile()
include("weapons/cw_cotz_zona_m1a_ebr/shared.lua")

SWEP.PrintName = "M14 EBR"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "7.62x51MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 140
SWEP.Shots = 1
SWEP.FireDelay = 0.08
SWEP.Recoil = 1.8
SWEP.SpeedDec = 30
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.13
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.2
SWEP.SpreadPerShot = 0.017
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
