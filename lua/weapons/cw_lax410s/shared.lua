AddCSLuaFile()
include("weapons/cw_cotz_gamma_eft_mts_255/shared.lua")

SWEP.PrintName = "MTS-255"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = ".45 ACP -41-"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 37.5
SWEP.Shots = 5
SWEP.FireDelay = 1.3
SWEP.Recoil = 5.5
SWEP.SpeedDec = 10
SWEP.AimSpread = 0.06
SWEP.HipSpread = 0.12
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.55
SWEP.SpreadPerShot = 0.012
SWEP.SpreadCooldown = 0.2
SWEP.ClumpSpread = 0.03
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005
