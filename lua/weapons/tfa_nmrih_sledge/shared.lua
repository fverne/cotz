-- No More Room in Hell melee weapon, moved from TFA's NMRiH melee base. Items still use its class name.
AddCSLuaFile()

SWEP.Base = "cw_cotz_nmrih_melee_base"
SWEP.PrintName = "Sledgehammer"
SWEP.Category = "TFA NMRIH - CotZ"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true

SWEP.ViewModel = "models/weapons/tfa_nmrih/v_me_sledge.mdl"
SWEP.WorldModel = "models/weapons/tfa_nmrih/w_me_sledge.mdl"
SWEP.ViewModelFOV = 50
SWEP.Slot = 3
SWEP.HoldType = "melee2"
SWEP.NormalHoldType = "melee2"
SWEP.RunHoldType = "melee2"
SWEP.SpeedDec = 35.25

SWEP.ChargeWindow = 0.3
SWEP.PrimaryAttackDamage = {117, 143}
SWEP.PrimaryAttackDamageType = DMG_CLUB
SWEP.PrimaryAttackRange = 85
SWEP.PrimaryAttackImpactTime = 0.475
SWEP.PrimaryAttackDelay = 1.5
SWEP.SecondaryAttackDamage = {315, 385}
SWEP.SecondaryAttackDamageType = DMG_CLUB
SWEP.SecondaryAttackRange = 90
SWEP.SecondaryAttackImpactTime = 0.4
SWEP.SecondaryAttackDelay = 1.5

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
	Draw = {{time = 0, sound = "Weapon_Sledge.Draw"}},
	Attack_Quick = {{time = 0.3, sound = "Weapon_Melee.FireaxeLight"}},
	Attack_Charge_End = {{time = 0.1, sound = "Weapon_Melee.FireaxeHeavy"}},
}
SWEP.PrimaryAttackHitSounds = {"Weapon_Melee_Blunt.Impact_Light"}
SWEP.SecondaryAttackHitSounds = {"Weapon_Melee_Blunt.Impact_Heavy"}

if CLIENT then
	SWEP.WM = SWEP.WorldModel
	SWEP.Offset = {
		Pos = {Forward = 4, Right = 0.75, Up = -2},
		Ang = {Up = -1, Right = 8, Forward = 185},
		Scale = 1,
	}
	SWEP.ViewModelBoneMods = {
		["ValveBiped.Bip01_R_Finger1"] = {pos = Vector(0, 0.254, 0.09), angle = Angle(15.968, -11.193, 1.437)},
		["ValveBiped.Bip01_R_Finger0"] = {pos = Vector(0, 0, 0), angle = Angle(3.552, 4.526, 0)},
		["Thumb04"] = {pos = Vector(0, 0, 0), angle = Angle(6, 0, 0)},
	}
end
