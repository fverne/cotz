AddCSLuaFile()
include("weapons/cw_cotz_gamma_mp133/shared.lua")

SWEP.PrintName = "MP-133"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 6
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "12 Gauge"
SWEP.FireModes = {"pump"}
SWEP.Primary.Automatic = false

SWEP.Damage = 42
SWEP.Shots = 9
SWEP.FireDelay = 0.7
SWEP.Recoil = 3.9
SWEP.SpeedDec = 10
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.06
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.35
SWEP.SpreadPerShot = 0.18
SWEP.SpreadCooldown = 0.2
SWEP.ClumpSpread = 0.025
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005
