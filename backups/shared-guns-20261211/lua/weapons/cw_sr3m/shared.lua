AddCSLuaFile()
include("weapons/cw_cotz_gamma_vihr/shared.lua")

SWEP.PrintName = "SR-3M 'Vikhr'"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x39MM"
SWEP.FireModes = {"auto", "semi", "3burst"}
SWEP.Primary.Automatic = true

SWEP.Damage = 200
SWEP.Shots = 1
SWEP.FireDelay = 0.0666667
SWEP.Recoil = 1.4
SWEP.SpeedDec = 20
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.11
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.1
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
SWEP.SuppressedOnEquip = false
