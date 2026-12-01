-- No More Room in Hell melee weapon, moved from TFA's NMRiH melee base. Items still use its class name.
AddCSLuaFile()

SWEP.Base = "cw_cotz_nmrih_melee_base"
SWEP.PrintName = "Hatchet"
SWEP.Category = "TFA NMRIH - CotZ"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true

SWEP.ViewModel = "models/weapons/tfa_nmrih/v_me_hatchet.mdl"
SWEP.WorldModel = "models/weapons/tfa_nmrih/w_me_hatchet.mdl"
SWEP.ViewModelFOV = 50
SWEP.Slot = 2
SWEP.HoldType = "melee2"
SWEP.NormalHoldType = "melee2"
SWEP.RunHoldType = "melee2"
SWEP.SpeedDec = 5.875

SWEP.ChargeWindow = 0.3
SWEP.PrimaryAttackDamage = {54, 66}
SWEP.PrimaryAttackDamageType = DMG_SLASH
SWEP.PrimaryAttackRange = 65
SWEP.PrimaryAttackImpactTime = 0.25
SWEP.PrimaryAttackDelay = 0.75
SWEP.SecondaryAttackDamage = {108, 132}
SWEP.SecondaryAttackDamageType = DMG_SLASH
SWEP.SecondaryAttackRange = 65
SWEP.SecondaryAttackImpactTime = 0.25
SWEP.SecondaryAttackDelay = 1.333

SWEP.Animations = {
	draw = "Draw",
	holster = "Holster",
	idle = "Idle",
	slash_primary = {"Attack_Quick", "Attack_Quick2"},
	slash_secondary = "Attack_Charge_End",
	charge_begin = "Attack_Charge_Begin",
	charge_loop = "Attack_Charge_Idle",
}

SWEP.Sounds = {
	Draw = {{time = 0, sound = "Weapon_Hatchet.Draw"}},
	Attack_Quick = {{time = 0.1, sound = "Weapon_Melee.HatchetLight"}},
	Attack_Quick2 = {{time = 0.1, sound = "Weapon_Melee.HatchetLight"}},
	Attack_Charge_End = {{time = 0.05, sound = "Weapon_Melee.HatchetHeavy"}},
}
SWEP.PrimaryAttackHitSounds = {"Weapon_Melee_Sharp.Impact_Light"}
SWEP.SecondaryAttackHitSounds = {"Weapon_Melee_Sharp.Impact_Heavy"}

if CLIENT then
	SWEP.WM = SWEP.WorldModel
	SWEP.Offset = {
		Pos = {Forward = 3.5, Right = 2, Up = -5},
		Ang = {Up = -1, Right = 5, Forward = 178},
		Scale = 1,
	}
	SWEP.ViewModelBoneMods = {
		["ValveBiped.Bip01_R_Finger1"] = {pos = Vector(0, 0.254, 0.09), angle = Angle(15.968, -11.193, 1.437)},
		["ValveBiped.Bip01_R_Finger0"] = {pos = Vector(0, 0, 0), angle = Angle(3.552, 4.526, 0)},
		["Thumb04"] = {pos = Vector(0, 0, 0), angle = Angle(6, 0, 0)},
		["Maglite"] = {scale = Vector(0.009, 0.009, 0.009), pos = Vector(0, 0, -30), angle = Angle(0, 0, 0)},
	}
end
