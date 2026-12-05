AddCSLuaFile()
include("weapons/cw_cotz_gamma_desert_eagle_nimble/shared.lua")

SWEP.PrintName = "Desert Eagle (.44 Magnum)"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 8
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = ".44 Magnum"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 150
SWEP.Shots = 1
SWEP.FireDelay = 0.12
SWEP.Recoil = 2.5
SWEP.SpeedDec = 5
SWEP.AimSpread = 0.008
SWEP.HipSpread = 0.07
SWEP.VelocitySensitivity = 2
SWEP.MaxSpreadInc = 0.15
SWEP.SpreadPerShot = 0.06
SWEP.SpreadCooldown = 0.25
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05
SWEP.CanRestOnObjects = false

AddCSLuaFile("cotz_gamma/ammo.lua")
SWEP.Attachments["+reload"] = nil
include("cotz_gamma/ammo.lua")(SWEP)
