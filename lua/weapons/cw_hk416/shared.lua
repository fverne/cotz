AddCSLuaFile()
include("weapons/cw_cotz_gamma_hk416/shared.lua")

SWEP.PrintName = "HK416"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "5.56x45MM"
SWEP.FireModes = {"auto", "3burst", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 86
SWEP.Shots = 1
SWEP.FireDelay = 0.066666666666667
SWEP.Recoil = 1.05
SWEP.SpeedDec = 20
SWEP.AimSpread = 0.004
SWEP.HipSpread = 0.045
SWEP.VelocitySensitivity = 1.8
SWEP.MaxSpreadInc = 0.08
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
SWEP.AimSwayIntensity = 0.6
