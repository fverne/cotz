AddCSLuaFile()
include("weapons/cw_cotz_gamma_mp153/shared.lua")

SWEP.PrintName = "Baikal MP-153"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 7
SWEP.Primary.DefaultClip = 7
SWEP.Primary.Ammo = "12 Gauge"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 40
SWEP.Shots = 9
SWEP.FireDelay = 0.4
SWEP.Recoil = 5.5
SWEP.SpeedDec = 20
SWEP.AimSpread = 0.015
SWEP.HipSpread = 0.06
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.55
SWEP.SpreadPerShot = 0.012
SWEP.SpreadCooldown = 0.2
SWEP.ClumpSpread = 0.01
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005
