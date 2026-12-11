AddCSLuaFile()
include("weapons/cw_cotz_gamma_vintorez_n1/shared.lua")

SWEP.PrintName = "VSS Vintorez"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 10
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x39MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 180
SWEP.Shots = 1
SWEP.FireDelay = 60 / 850
SWEP.Recoil = 2.3
SWEP.SpeedDec = 20
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.1
SWEP.VelocitySensitivity = 6
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.02
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
SWEP.SuppressedOnEquip = true
SWEP.FireSoundSuppressed = SWEP.FireSound
