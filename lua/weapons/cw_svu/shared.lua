AddCSLuaFile()
include("weapons/cw_cotz_gamma_svu_nimble/shared.lua")

SWEP.PrintName = "OTs-03A SVU-A"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "7.62x54MMR"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 200
SWEP.Shots = 1
SWEP.FireDelay = 0.127
SWEP.Recoil = 2.8
SWEP.SpeedDec = 30
SWEP.AimSpread = 0.0015
SWEP.HipSpread = 0.170
SWEP.VelocitySensitivity = 1.6
SWEP.MaxSpreadInc = 0.1
SWEP.SpreadPerShot = 0.01
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
