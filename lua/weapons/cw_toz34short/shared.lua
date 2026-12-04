AddCSLuaFile()
include("weapons/cw_cotz_gamma_toz34_obrez/shared.lua")

SWEP.PrintName = "TOZ-34 Sawnoff"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 2
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "12 Gauge"
SWEP.FireModes = {"break"}
SWEP.Primary.Automatic = false

SWEP.Damage = 35
SWEP.Shots = 9
SWEP.FireDelay = 0.05
SWEP.Recoil = 5
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.006
SWEP.HipSpread = 0.06
SWEP.VelocitySensitivity = 7
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.3
SWEP.SpreadCooldown = 0.2
SWEP.ClumpSpread = 0.035
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005
SWEP.CanRestOnObjects = false
