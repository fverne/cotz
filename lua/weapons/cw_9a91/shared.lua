AddCSLuaFile()
include("weapons/cw_cotz_gamma_wpn_9a91/shared.lua")

SWEP.PrintName = "9A-91"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x39MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 160
SWEP.Shots = 1
SWEP.FireDelay = 0.0923077
SWEP.Recoil = 1.5
SWEP.SpeedDec = 30
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.10
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.15
SWEP.SpreadPerShot = 0.015
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007

include("cotz_gamma/ammo.lua")(SWEP)
