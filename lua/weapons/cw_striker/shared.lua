AddCSLuaFile()
include("weapons/cw_cotz_gamma_protecta/shared.lua")

SWEP.PrintName = "Armsel Protecta"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 12
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "12 Gauge"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 42
SWEP.Shots = 9
SWEP.FireDelay = 0.18
SWEP.Recoil = 3
SWEP.SpeedDec = 20
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.07
SWEP.VelocitySensitivity = 0.5
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.ClumpSpread = 0.035
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
