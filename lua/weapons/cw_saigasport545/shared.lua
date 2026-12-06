AddCSLuaFile()
include("weapons/cw_cotz_gamma_sks_b/shared.lua")

SWEP.PrintName = "SKS (5.45x39mm)"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 10
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "5.45x39MM"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 70
SWEP.Shots = 1
SWEP.FireDelay = 0.08
SWEP.Recoil = 1.9
SWEP.SpeedDec = 15
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.11
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.08
SWEP.SpreadPerShot = 0.03
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007

AddCSLuaFile("cotz_gamma/ammo.lua")
SWEP.Attachments["+reload"] = nil
include("cotz_gamma/ammo.lua")(SWEP)
