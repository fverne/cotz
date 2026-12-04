AddCSLuaFile()
include("weapons/cw_cotz_gamma_k98/shared.lua")

SWEP.PrintName = "Karabiner 98k (.22 LR)"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = ".22LR"

SWEP.Damage = 90
SWEP.Shots = 1
SWEP.Recoil = 0.7
SWEP.SpeedDec = 15
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.1
SWEP.VelocitySensitivity = 15
SWEP.MaxSpreadInc = 0.9
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005

include("cotz_gamma/ammo.lua")(SWEP)
