AddCSLuaFile()
include("weapons/cw_cotz_gamma_colt1911_camo/shared.lua")

SWEP.PrintName = "L.A.R. Grizzly Win Mag"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 13
SWEP.Primary.DefaultClip = 13
SWEP.Primary.Ammo = ".45 ACP"
SWEP.FireModes = {"auto"}
SWEP.Primary.Automatic = true

SWEP.Damage = 70
SWEP.Shots = 1
SWEP.FireDelay = 0.085
SWEP.Recoil = 1.7
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.017
SWEP.HipSpread = 0.035
SWEP.VelocitySensitivity = 1.2
SWEP.MaxSpreadInc = 0.06
SWEP.SpreadPerShot = 0.02
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05
SWEP.CanRestOnObjects = false

AddCSLuaFile("cotz_gamma/ammo.lua")
SWEP.Attachments["+reload"] = nil
include("cotz_gamma/ammo.lua")(SWEP)
