AddCSLuaFile()
-- The ZONA vz.61 Improved model carries a top rail with fitted optics; the GAMMA vz61 has none.
include("weapons/cw_cotz_zona_vz61_scorpion_m1/shared.lua")

SWEP.PrintName = "Skorpion (9x19mm)"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"auto", "semi"}
SWEP.Primary.Automatic = true

SWEP.Damage = 46
SWEP.Shots = 1
SWEP.FireDelay = 0.0705
SWEP.Recoil = 1.4
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.06
SWEP.VelocitySensitivity = 5
SWEP.MaxSpreadInc = 0.05
SWEP.SpreadPerShot = 0.01
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007

include("cotz_gamma/ammo.lua")(SWEP)
