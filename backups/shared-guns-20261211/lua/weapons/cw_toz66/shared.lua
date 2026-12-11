AddCSLuaFile()
include("weapons/cw_cotz_gamma_bm16_full/shared.lua")

SWEP.PrintName = "TOZ-66"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 2
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "12 Gauge"
SWEP.FireModes = {"break", "2burst"}
SWEP.Primary.Automatic = false

SWEP.Damage = 35
SWEP.Shots = 9
SWEP.FireDelay = 0.06
SWEP.Recoil = 3
SWEP.SpeedDec = 10
SWEP.AimSpread = 0.006
SWEP.HipSpread = 0.06
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.3
SWEP.SpreadCooldown = 0.2
SWEP.ClumpSpread = 0.0095
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005
SWEP.CanRestOnObjects = false

AddCSLuaFile("cotz_gamma/double_barrel.lua")
include("cotz_gamma/double_barrel.lua")(SWEP)
