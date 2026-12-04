AddCSLuaFile()
include("weapons/cw_cotz_gamma_winchester1873/shared.lua")

SWEP.PrintName = "Winchester 1873 (.44 Magnum)"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 11
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = ".44 Magnum"

SWEP.Damage = 180
SWEP.Shots = 1
SWEP.Recoil = 7.5
SWEP.SpeedDec = 10
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.06
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.55
SWEP.SpreadPerShot = 0.012
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.3
SWEP.WearEffect = 0.005

include("cotz_gamma/ammo.lua")(SWEP)
