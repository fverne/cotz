AddCSLuaFile()
include("weapons/cw_cotz_gamma_mac10/shared.lua")

SWEP.PrintName = "Ingram MAC-10"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"auto"}
SWEP.Primary.Automatic = true

SWEP.Damage = 39
SWEP.Shots = 1
SWEP.FireDelay = 0.05
SWEP.Recoil = 1.6
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.055
SWEP.VelocitySensitivity = 2
SWEP.MaxSpreadInc = 0.08
SWEP.SpreadPerShot = 0.016
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007

AddCSLuaFile("cotz_gamma/ammo.lua")
SWEP.Attachments["+reload"] = nil
include("cotz_gamma/ammo.lua")(SWEP)
