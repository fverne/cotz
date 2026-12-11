AddCSLuaFile()
include("weapons/cw_cotz_zona_eft_pm/shared.lua")

SWEP.PrintName = "PM (7.62x25mm)"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 7
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "7.62x25MM"

SWEP.Damage = 45
SWEP.FireDelay = 0.12
SWEP.Recoil = 1.1
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.03
SWEP.VelocitySensitivity = 2
SWEP.MaxSpreadInc = 0.35
SWEP.SpreadPerShot = 0.18
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05

include("cotz_gamma/ammo.lua")(SWEP)
