AddCSLuaFile()
AddCSLuaFile("weapons/cw_cotz_gamma_k98/shared.lua")
include("weapons/cw_cotz_gamma_k98/shared.lua")

SWEP.PrintName = "Karabiner 98k (.357 Magnum)"
SWEP.Primary.Ammo = ".357 Magnum"
SWEP.Category = include("cotz_gamma/categories.lua")(SWEP.Primary.Ammo)

SWEP.Damage = 160
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.13
SWEP.VelocitySensitivity = 3
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2

include("cotz_gamma/ammo.lua")(SWEP)
