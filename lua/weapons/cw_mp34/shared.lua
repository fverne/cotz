AddCSLuaFile()
include("weapons/cw_cotz_gamma_kiparis/shared.lua")

SWEP.PrintName = "Kiparis (9x19mm)"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"auto","semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 46
SWEP.Shots = 1
SWEP.FireDelay = 60/700
SWEP.Recoil = 1.4
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.065
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.08
SWEP.SpreadPerShot = 0.012
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007

include("cotz_gamma/ammo.lua")(SWEP)
