AddCSLuaFile()
include("weapons/cw_cotz_gamma_udp9/shared.lua")

SWEP.PrintName = "UDP-9 Carbine"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 33
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"auto", "3burst", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 56
SWEP.Shots = 1
SWEP.FireDelay = 0.075
SWEP.Recoil = 1.1
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.055
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.08
SWEP.SpreadPerShot = 0.009
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
