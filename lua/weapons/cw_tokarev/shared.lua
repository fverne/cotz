AddCSLuaFile()
include("weapons/cw_cotz_gamma_tt33/shared.lua")

SWEP.PrintName = "Tokarev TT-33"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 8
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "7.62x25MM"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 43
SWEP.Shots = 1
SWEP.FireDelay = 0.08
SWEP.Recoil = 1.55
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.055
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.07
SWEP.SpreadPerShot = 0.03
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05
SWEP.CanRestOnObjects = false
