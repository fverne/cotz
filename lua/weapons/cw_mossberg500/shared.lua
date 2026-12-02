AddCSLuaFile()
include("weapons/cw_cotz_gamma_remington870/shared.lua")

SWEP.PrintName = "Remington 870"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "12 Gauge"
SWEP.FireModes = {"pump"}
SWEP.Primary.Automatic = false

SWEP.Damage = 38
SWEP.Shots = 9
SWEP.FireDelay = 1.0
SWEP.Recoil = 4.5
SWEP.SpeedDec = 15
SWEP.AimSpread = 0.015
SWEP.HipSpread = 0.06
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.35
SWEP.SpreadPerShot = 0.19
SWEP.SpreadCooldown = 0.2
SWEP.ClumpSpread = 0.030
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005
