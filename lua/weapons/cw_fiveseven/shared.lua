AddCSLuaFile()
include("weapons/cw_cotz_gamma_fn57/shared.lua")

SWEP.PrintName = "Five-seveN"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "5.7x28MM"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 75
SWEP.Shots = 1
SWEP.FireDelay = 0.08
SWEP.Recoil = 0.9
SWEP.SpeedDec = 10
SWEP.AimSpread = 0.015
SWEP.HipSpread = 0.06
SWEP.VelocitySensitivity = 2
SWEP.MaxSpreadInc = 0.1
SWEP.SpreadPerShot = 0.02
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05
SWEP.CanRestOnObjects = false
