AddCSLuaFile()
include("weapons/cw_cotz_gamma_sig226/shared.lua")

SWEP.PrintName = "SIG P226R"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 15
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "9x19MM"
SWEP.FireModes = {"semi"}
SWEP.Primary.Automatic = false

SWEP.Damage = 58
SWEP.Shots = 1
SWEP.FireDelay = 0.08
SWEP.Recoil = 1.1
SWEP.SpeedDec = 0
SWEP.AimSpread = 0.025
SWEP.HipSpread = 0.06
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.075
SWEP.SpreadPerShot = 0.02
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05

include("cotz_gamma/ammo.lua")(SWEP)
