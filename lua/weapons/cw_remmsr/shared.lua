AddCSLuaFile()
AddCSLuaFile("weapons/cw_cotz_gamma_dvl10/shared.lua")
include("weapons/cw_cotz_gamma_dvl10/shared.lua")

SWEP.PrintName = "DVL-10 M2 Urbana (.338 Lapua)"
SWEP.Primary.Ammo = ".338 Lapua"
SWEP.Category = include("cotz_gamma/categories.lua")(SWEP.Primary.Ammo)

SWEP.Damage = 550
SWEP.AimSpread = 0.005
SWEP.HipSpread = 0.1
SWEP.VelocitySensitivity = 18
SWEP.MaxSpreadInc = 0.9
SWEP.SpreadPerShot = 0.007
SWEP.SpreadCooldown = 0.2

include("cotz_gamma/ammo.lua")(SWEP)
