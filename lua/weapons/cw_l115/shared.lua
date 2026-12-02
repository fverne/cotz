AddCSLuaFile()
include("weapons/cw_cotz_gamma_l96a1m/shared.lua")

SWEP.PrintName = "Accuracy International AWSM"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = ".338 Lapua"
SWEP.FireModes = {"bolt"}
SWEP.Primary.Automatic = false

SWEP.Damage = 450
SWEP.Shots = 1
SWEP.FireDelay = 1.5
SWEP.Recoil = 4.8
SWEP.SpeedDec = 35
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.05
SWEP.VelocitySensitivity = 10
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005

AddCSLuaFile("cotz_gamma/ammo.lua")
SWEP.Attachments["+reload"] = nil
include("cotz_gamma/ammo.lua")(SWEP)
