AddCSLuaFile()
include("weapons/cw_cotz_gamma_uzi/shared.lua")

SWEP.PrintName = "IMI Uzi Custom"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 18
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = ".50 AE"
SWEP.FireModes = {"auto"}
SWEP.Primary.Automatic = true

SWEP.Damage = 150
SWEP.Shots = 1
SWEP.FireDelay = 0.1
SWEP.Recoil = 2.6
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.02
SWEP.HipSpread = 0.085
SWEP.VelocitySensitivity = 1
SWEP.MaxSpreadInc = 0.08
SWEP.SpreadPerShot = 0.07
SWEP.SpreadCooldown = 0.2
SWEP.DurabilityDamage = 0.005
SWEP.WearDamage = 0.05
SWEP.WearEffect = 0.007

AddCSLuaFile("cotz_gamma/ammo.lua")
SWEP.Attachments["+reload"] = nil
include("cotz_gamma/ammo.lua")(SWEP)
