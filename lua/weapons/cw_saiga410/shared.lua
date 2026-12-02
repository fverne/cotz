AddCSLuaFile()
include("weapons/cw_cotz_gamma_saiga12s/shared.lua")

SWEP.PrintName = "Saiga-410"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 8
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = ".45 ACP -41-"
include("cotz_gamma/ammo.lua")(SWEP)
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 32
SWEP.Shots = 5
SWEP.FireDelay = 0.2
SWEP.Recoil = 3
SWEP.SpeedDec = 20
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.08
SWEP.VelocitySensitivity = 0.5
SWEP.MaxSpreadInc = 0.1
SWEP.SpreadPerShot = 0.06
SWEP.SpreadCooldown = 0.2
SWEP.ClumpSpread = 0.014
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007

AddCSLuaFile("cotz_gamma/ammo.lua")
SWEP.Attachments["+reload"] = nil
include("cotz_gamma/ammo.lua")(SWEP)
