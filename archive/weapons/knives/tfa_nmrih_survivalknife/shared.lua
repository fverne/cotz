-- No More Room in Hell melee weapon, moved from TFA's NMRiH melee base. Items still use its class name.
AddCSLuaFile()

SWEP.Base = "cw_cotz_nmrih_melee_base"
SWEP.PrintName = "Survival Knife"
SWEP.Category = "TFA NMRIH - CotZ"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true

SWEP.ViewModel = "models/weapons/tfa_nmrih/me_survivalknife/v_me_survivalknife.mdl"
SWEP.WorldModel = "models/bf4_sweps/w_knife_dive.mdl"
SWEP.ViewModelFOV = 50
SWEP.Slot = 1
SWEP.HoldType = "knife"
SWEP.NormalHoldType = "knife"
SWEP.RunHoldType = "knife"
SWEP.SpeedDec = 0

SWEP.ChargeWindow = 0.3
SWEP.PrimaryAttackDamage = {54, 66}
SWEP.PrimaryAttackDamageType = DMG_SLASH
SWEP.PrimaryAttackRange = 40
SWEP.PrimaryAttackImpactTime = 0.25
SWEP.PrimaryAttackDelay = 0.706
SWEP.SecondaryAttackDamage = {81, 99}
SWEP.SecondaryAttackDamageType = DMG_SLASH
SWEP.SecondaryAttackRange = 40
SWEP.SecondaryAttackImpactTime = 0.25
SWEP.SecondaryAttackDelay = 1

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
	Attack_Quick = {{time = 0.1, sound = "Weapon_KitKnife.SwingLight"}},
	Attack_Charge_End = {{time = 0.05, sound = "Weapon_KitKnife.SwingHeavy"}},
}
SWEP.PrimaryAttackHitSounds = {"Weapon_Melee_Sharp.Impact_Light"}
SWEP.SecondaryAttackHitSounds = {"Weapon_Melee_Sharp.Impact_Heavy"}

if CLIENT then
	SWEP.WM = SWEP.WorldModel
	SWEP.Offset = {
		Pos = {Forward = 35, Right = 1, Up = -1},
		Ang = {Up = -90, Right = 180, Forward = 90},
		Scale = 1.3,
	}
	SWEP.ViewModelBoneMods = {
		["ValveBiped.Bip01_R_Finger1"] = {pos = Vector(0, 0.254, 0.09), angle = Angle(15.968, -11.193, 1.437)},
		["ValveBiped.Bip01_R_Finger0"] = {pos = Vector(0, 0, 0), angle = Angle(3.552, 4.526, 0)},
		["Thumb04"] = {pos = Vector(0, 0, 0), angle = Angle(6, 0, 0)},
	}
end
