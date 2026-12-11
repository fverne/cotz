AddCSLuaFile()
include("weapons/cw_cotz_gamma_sr2_veresk/shared.lua")

SWEP.PrintName = "SR-2 Veresk"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 30
SWEP.Primary.Ammo = "9x21MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 95
SWEP.Shots = 1
SWEP.FireDelay = 60 / 900
SWEP.Recoil = 1.6
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.085
SWEP.VelocitySensitivity = 1
SWEP.MaxSpreadInc = 0.06
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007
SWEP.CanRestOnObjects = true
SWEP.SuppressedOnEquip = false
