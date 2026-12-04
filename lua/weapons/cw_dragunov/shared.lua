AddCSLuaFile()
include("weapons/cw_cotz_gamma_svd_m1/shared.lua")

SWEP.PrintName = "Dragunov SVD"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 10
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "7.62x54MMR"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 190
SWEP.Shots = 1
SWEP.FireDelay = 0.1714286
SWEP.Recoil = 1.8
SWEP.SpeedDec = 30
SWEP.AimSpread = 0.003
SWEP.HipSpread = 0.12
SWEP.VelocitySensitivity = 6
SWEP.MaxSpreadInc = 0.1
SWEP.SpreadPerShot = 0.02
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
