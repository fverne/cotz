AddCSLuaFile()
include("weapons/cw_cotz_gamma_aps/shared.lua")

SWEP.PrintName = "Stechkin APS"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x18MM"
SWEP.FireModes = {"auto"}
SWEP.Primary.Automatic = true

SWEP.Damage = 47
SWEP.Shots = 1
SWEP.FireDelay = 0.0923076923
SWEP.Recoil = 1.45
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.02
SWEP.HipSpread = 0.05
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.05
SWEP.SpreadPerShot = 0.006
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05
SWEP.CanRestOnObjects = false
SWEP.SuppressedOnEquip = false
