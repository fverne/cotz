-- Source: newer Russian Anomaly pack, Flaymi. English text: n.kny CZ. CW conversion: COTZ.

AddCSLuaFile()

SWEP.Base = "cw_cotz_melee_base"
SWEP.PrintName = "Hunting knife"
SWEP.Category = "S.T.A.L.K.E.R. Anomaly [CW 2.0]"
SWEP.Author = "Flaymi"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.IconLetter = "b"

SWEP.ViewModel = "models/flaymi/anomaly/weapons/v_models/knife_hunting.mdl"
SWEP.WorldModel = "models/flaymi/anomaly/weapons/w_models/wpn_knife_hunting_w.mdl"
SWEP.ViewModelFOV = 55
SWEP.AimViewModelFOV = 55
SWEP.ViewModelFlip = false
SWEP.Slot = 1
SWEP.SlotPos = 3
SWEP.HoldType = "knife"
SWEP.NormalHoldType = "knife"
SWEP.RunHoldType = "knife"
SWEP.SpeedDec = 0
SWEP.DeployTime = 0.733333

SWEP.ChargeWindow = 0.3
SWEP.ChargeHoldTime = 0.2
SWEP.PrimaryAttackDamage = 42
SWEP.PrimaryAttackRange = 60
SWEP.PrimaryAttackImpactTime = 0.3
SWEP.PrimaryAttackDelay = 1.2
SWEP.SecondaryAttackDamage = 71
SWEP.SecondaryAttackRange = 60
SWEP.SecondaryAttackImpactTime = 0.3
SWEP.SecondaryAttackDelay = 1

SWEP.Animations = {
	idle = "anm_idle",
	draw = "anm_show",
	holster = "anm_hide",
	slash_primary = "anm_attack",
	slash_secondary = "anm_attack2",
}

SWEP.Sounds = {
	anm_hide = {{time = 0, sound = "TFA_ANOMALY.KNIFE.Holster"}},
	anm_show = {{time = 0, sound = "TFA_ANOMALY.KNIFE.Draw"}},
	anm_attack = {{time = 0, sound = "weapons/flaymi/stalker/anomaly/knife_1.wav"}},
	anm_attack2 = {{time = 0, sound = "weapons/flaymi/stalker/anomaly/knife_1.wav"}},
}
SWEP.PrimaryAttackHitSounds = {"weapons/flaymi/stalker/anomaly/axe/hurt4.wav"}
SWEP.SecondaryAttackHitSounds = {"weapons/flaymi/stalker/anomaly/axe/hurt4.wav"}
SWEP.MiscHitSounds = {"weapons/flaymi/stalker/anomaly/axe/impact_wpn_large_asphalt2.wav"}

if CLIENT then
	SWEP.WM = "models/flaymi/anomaly/weapons/w_models/wpn_knife_hunting_w.mdl"
	SWEP.WMPos = Vector(1.2, -2, -3.5)
	SWEP.WMAng = Vector(90, 0, 0)
	SWEP.SelectIcon = surface.GetTextureID("vgui/entities/tfa_anomaly_knife_hunting")
	killicon.Add("cw_anomaly_knife_hunting", "vgui/killicons/tfa_anomaly_knife_hunting", Color(255, 255, 255))
end
