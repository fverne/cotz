-- No More Room in Hell melee weapon, moved from TFA's NMRiH melee base. Items still use its class name.
AddCSLuaFile()

SWEP.Base = "cw_cotz_nmrih_melee_base"
SWEP.PrintName = "Baseball Bat"
SWEP.Category = "TFA NMRIH - CotZ"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true

SWEP.ViewModel = "models/weapons/tfa_nmrih/v_me_bat_metal.mdl"
SWEP.WorldModel = "models/weapons/tfa_nmrih/w_me_bat_metal.mdl"
SWEP.ViewModelFOV = 50
SWEP.Slot = 2
SWEP.HoldType = "melee2"
SWEP.NormalHoldType = "melee2"
SWEP.RunHoldType = "melee2"
SWEP.SpeedDec = 23.5

SWEP.ChargeWindow = 0.3
SWEP.PrimaryAttackDamage = {45, 55}
SWEP.PrimaryAttackDamageType = DMG_CLUB
SWEP.PrimaryAttackRange = 75
SWEP.PrimaryAttackImpactTime = 0.35
SWEP.PrimaryAttackDelay = 1.2
SWEP.SecondaryAttackDamage = {72, 88}
SWEP.SecondaryAttackDamageType = DMG_CLUB
SWEP.SecondaryAttackRange = 70
SWEP.SecondaryAttackImpactTime = 0.25
SWEP.SecondaryAttackDelay = 1.333

SWEP.Animations = {
	draw = "Draw",
	holster = "Holster",
	idle = "Idle",
	slash_primary = "Attack_Quick",
	slash_secondary = "Attack_Charge_End",
	charge_begin = "Attack_Charge_Begin",
	charge_loop = "Attack_Charge_Idle",
}

SWEP.Sounds = {
	Draw = {{time = 0, sound = "Weapon_Bat.Draw"}},
	Attack_Quick = {{time = 0.2, sound = "Weapon_Melee.BatLight"}},
	Attack_Charge_End = {{time = 0.05, sound = "Weapon_Melee.BatHeavy"}},
}
SWEP.PrimaryAttackHitSounds = {"Weapon_Melee_Blunt.Impact_Light"}
SWEP.SecondaryAttackHitSounds = {"Weapon_Melee_Blunt.Impact_Heavy"}

if CLIENT then
	SWEP.WM = SWEP.WorldModel
	SWEP.Offset = {
		Pos = {Forward = 0.5, Right = 1, Up = -4.7},
		Ang = {Up = -1, Right = 5, Forward = 178},
		Scale = 1,
	}
	SWEP.ViewModelBoneMods = {
		["ValveBiped.Bip01_R_Finger1"] = {pos = Vector(0, 0.254, 0.09), angle = Angle(15.968, -11.193, 1.437)},
		["ValveBiped.Bip01_R_Finger0"] = {pos = Vector(0, 0, 0), angle = Angle(3.552, 4.526, 0)},
		["Thumb04"] = {pos = Vector(0, 0, 0), angle = Angle(6, 0, 0)},
		["Middle04"] = {pos = Vector(0, 0, 0), angle = Angle(-8.212, 1.121, 1.263)},
		["Pinky05"] = {pos = Vector(0, 0, 0), angle = Angle(11.793, 4.677, 11.218)},
	}
end
