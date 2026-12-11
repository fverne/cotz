AddCSLuaFile()
include("weapons/cw_cotz_gamma_dvl10_m1/shared.lua")

SWEP.PrintName = "DVL-10 M1 Saboteur"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 10
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = ".338 Lapua"

SWEP.Damage = 450
SWEP.Shots = 1
SWEP.Recoil = 4.2
SWEP.SpeedDec = 30
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.12
SWEP.VelocitySensitivity = 15
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.1
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005

include("cotz_gamma/ammo.lua")(SWEP)
