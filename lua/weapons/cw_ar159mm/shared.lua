AddCSLuaFile()
include("weapons/cw_cotz_gamma_udp9/shared.lua")

SWEP.PrintName = "UDP-9 Carbine"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"auto", "3burst", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 43
SWEP.Shots = 1
SWEP.FireDelay = 60 / 937
SWEP.Recoil = 0.8
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.035
SWEP.HipSpread = 0.065
SWEP.VelocitySensitivity = 8
SWEP.MaxSpreadInc = 0.05
SWEP.SpreadPerShot = 0.006
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
