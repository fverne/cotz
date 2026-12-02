AddCSLuaFile()
include("weapons/cw_cotz_gamma_wincheaster1300/shared.lua")

SWEP.PrintName = "Winchester 1300"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 4
SWEP.Primary.DefaultClip = 4
SWEP.Primary.Ammo = "12 Gauge"
SWEP.FireModes = {"pump"}
SWEP.Primary.Automatic = false

SWEP.Damage = 35
SWEP.Shots = 9
SWEP.FireDelay = 60 / 120
SWEP.Recoil = 4.2
SWEP.SpeedDec = 15
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.06
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.16
SWEP.SpreadCooldown = 0.2
SWEP.ClumpSpread = 0.018
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005
