AddCSLuaFile()
include("weapons/cw_cotz_gamma_m98b/shared.lua")

SWEP.PrintName = "Barrett M98b"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 10
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = ".338 Lapua"
SWEP.FireModes = {"bolt"}
SWEP.Primary.Automatic = false

SWEP.Damage = 450
SWEP.Shots = 1
SWEP.FireDelay = 1.7142857
SWEP.Recoil = 7.2
SWEP.SpeedDec = 35
SWEP.AimSpread = 0.003
SWEP.HipSpread = 0.08
SWEP.VelocitySensitivity = 18
SWEP.MaxSpreadInc = 0.9
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005

AddCSLuaFile("cotz_gamma/ammo.lua")
SWEP.Attachments["+reload"] = nil
include("cotz_gamma/ammo.lua")(SWEP)
