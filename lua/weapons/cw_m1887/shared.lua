AddCSLuaFile()
include("weapons/cw_cotz_gamma_toz106_m1/shared.lua")

SWEP.PrintName = "TOZ-106 M1 (12 Gauge)"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 6
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "12 Gauge"

SWEP.Damage = 42
SWEP.Shots = 9
SWEP.ClumpSpread = 0.03
SWEP.Recoil = 5
SWEP.SpeedDec = 10
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.08
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.35
SWEP.SpreadPerShot = 0.25
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005

include("cotz_gamma/ammo.lua")(SWEP)
