AddCSLuaFile()
include("weapons/cw_cotz_gamma_toz106/shared.lua")

SWEP.PrintName = "TOZ-106 (12 Gauge)"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 3
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "12 Gauge"

SWEP.Damage = 35
SWEP.Shots = 9
SWEP.ClumpSpread = 0.045
SWEP.Recoil = 6.6
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.015
SWEP.HipSpread = 0.06
SWEP.VelocitySensitivity = 7
SWEP.MaxSpreadInc = 0.35
SWEP.SpreadPerShot = 0.22
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005

include("cotz_gamma/ammo.lua")(SWEP)
