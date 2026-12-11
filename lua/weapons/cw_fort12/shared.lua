AddCSLuaFile()
include("weapons/cw_cotz_zona_fort17/shared.lua")

SWEP.PrintName = "Fort-17"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 13
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x18MM"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 50
SWEP.Shots = 1
SWEP.FireDelay = 0.08
SWEP.Recoil = 1.4
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.02
SWEP.HipSpread = 0.05
SWEP.VelocitySensitivity = 2
SWEP.MaxSpreadInc = 0.12
SWEP.SpreadPerShot = 0.015
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05
SWEP.CanRestOnObjects = false
