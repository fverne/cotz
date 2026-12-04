AddCSLuaFile()
include("weapons/cw_cotz_gamma_val/shared.lua")

SWEP.PrintName = "AS Val"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x39MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 180
SWEP.Shots = 1
SWEP.FireDelay = 0.0666667
SWEP.Recoil = 1.8
SWEP.SpeedDec = 25
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.15
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.09
SWEP.SpreadPerShot = 0.014
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
SWEP.SuppressedOnEquip = true
SWEP.FireSoundSuppressed = SWEP.FireSound
