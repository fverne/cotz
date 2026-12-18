AddCSLuaFile()
include("weapons/cw_cotz_zona_eft_pb/shared.lua")

SWEP.PrintName = "PB"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 8
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x18MM"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 47
SWEP.FireDelay = 0.12
SWEP.Recoil = 1.2
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.065
SWEP.VelocitySensitivity = 2
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.002
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05

include("cotz_gamma/ammo.lua")(SWEP)
