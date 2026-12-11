AddCSLuaFile()
include("weapons/cw_cotz_gamma_vssk/shared.lua")

SWEP.PrintName = "VSSK 'Vykhlop'"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "12.7x55mm"
SWEP.FireModes = {"bolt"}
SWEP.Primary.Automatic = false

SWEP.Damage = 650
SWEP.Shots = 1
SWEP.FireDelay = 1.7647059
SWEP.Recoil = 2.8
SWEP.SpeedDec = 35
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.015
SWEP.VelocitySensitivity = 12
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005
SWEP.QuickScopeSpreadIncrease = 0.2
SWEP.SuppressedOnEquip = true
SWEP.FireSoundSuppressed = SWEP.FireSound
