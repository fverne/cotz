AddCSLuaFile()
include("weapons/cw_cotz_gamma_mosin/shared.lua")

SWEP.PrintName = "Mosin Nagant"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "7.62x54MMR"
SWEP.FireModes = {"bolt"}
SWEP.Primary.Automatic = false

SWEP.Damage = 190
SWEP.Shots = 1
SWEP.FireDelay = 1.5789474
SWEP.Recoil = 2.2
SWEP.SpeedDec = 25
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.15
SWEP.VelocitySensitivity = 9
SWEP.MaxSpreadInc = 0.9
SWEP.SpreadPerShot = 0.09
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005
