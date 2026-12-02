AddCSLuaFile()
include("weapons/cw_cotz_gamma_toz34_mark4_23/shared.lua")

SWEP.PrintName = "TOZ-34 Special"
SWEP.Category = "STALKER Weapons"
SWEP.CotzGammaHands = true

SWEP.Primary.ClipSize = 2
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Ammo = "12 Gauge"
include("cotz_gamma/ammo.lua")(SWEP)
SWEP.FireModes = {"break", "2burst"}
SWEP.Primary.Automatic = false

SWEP.Damage = 48
SWEP.Shots = 9
SWEP.FireDelay = 0.08
SWEP.Recoil = 2.5
SWEP.SpeedDec = 15
SWEP.AimSpread = 0.004
SWEP.HipSpread = 0.05
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2
SWEP.ClumpSpread = 0.007
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005
SWEP.CanRestOnObjects = false

AddCSLuaFile("cotz_gamma/double_barrel.lua")
include("cotz_gamma/double_barrel.lua")(SWEP)

AddCSLuaFile("cotz_gamma/ammo.lua")
include("cotz_gamma/ammo.lua")(SWEP)
