AddCSLuaFile()
include("weapons/cw_cotz_gamma_svt40/shared.lua")

SWEP.PrintName = "SVT 40"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 10
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "7.62x54MMR"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 140
SWEP.Shots = 1
SWEP.FireDelay = 0.08
SWEP.Recoil = 2.5
SWEP.SpeedDec = 25
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.15
SWEP.VelocitySensitivity = 7
SWEP.MaxSpreadInc = 0.1
SWEP.SpreadPerShot = 0.033
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
