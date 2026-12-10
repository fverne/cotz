AddCSLuaFile()
AddCSLuaFile("cl_hands.lua")
AddCSLuaFile("cotz_gamma/ammo.lua")
AddCSLuaFile("cotz_gamma/ads_recoil.lua")
AddCSLuaFile("cotz_gamma/draw_ready_times.lua")

local SOUND_PATH = "cotz/gamma/pm/"
local RELOAD_TIME = 92 / 30
local EMPTY_RELOAD_TIME = 114 / 30

SWEP.Base = "cw_base"
SWEP.PrintName = "GAMMA PM"
SWEP.Category = "GAMMA Weapons (9x18mm)"
SWEP.Author = table.concat({
	"GAMMA 3DSS (Redotix99, Andtheherois, party50)",
	"Pretty Pistols Pack (Blackgrowl)",
	"THAP Rework (IENCE)",
	"Dark Signal Audio Pack (Shrike)",
}, ", ")
SWEP.Spawnable = true
SWEP.AdminOnly = true

SWEP.ViewModel = "models/cotz/gamma/view/c_pm.mdl"
SWEP.WorldModel = "models/cotz/gamma/world/w_pm.mdl"
SWEP.DeployReadyTimes = include("cotz_gamma/draw_ready_times.lua")[SWEP.ViewModel]
SWEP.ViewModelFOV = 58
SWEP.AimViewModelFOV = 58
SWEP.ViewModelFlip = false
SWEP.UseHands = true

SWEP.Slot = 2
SWEP.HoldType = "pistol"
SWEP.NormalHoldType = "pistol"
SWEP.RunHoldType = "normal"
SWEP.FireModes = {"semi"}
SWEP.Primary = {ClipSize = 8, DefaultClip = 8, Automatic = false, Ammo = "9x18MM"}
SWEP.Damage = 47
SWEP.FireDelay = 0.1
SWEP.Recoil = 1.5
SWEP.HipSpread = 0.045
SWEP.AimSpread = 0.025
SWEP.VelocitySensitivity = 4
SWEP.MaxSpreadInc = 0.4
SWEP.SpreadPerShot = 0.013
SWEP.SpreadCooldown = 0.2
SWEP.Shots = 1
SWEP.WearDamage = 0.14
SWEP.WearEffect = 0.05
SWEP.SpeedDec = 0
SWEP.CanRestOnObjects = false

SWEP.DeployTime = 24 / 30
SWEP.HolsterTime = 23 / 30
SWEP.ReloadTime = RELOAD_TIME
SWEP.ReloadTime_Empty = EMPTY_RELOAD_TIME
SWEP.ReloadHalt = RELOAD_TIME
SWEP.ReloadHalt_Empty = EMPTY_RELOAD_TIME
SWEP.ReloadSpeed = 1
SWEP.ShotgunReload = false

SWEP.Animations = {
	idle = "idle",
	idle_empty = "idle_empty",
	idle_aim = "idle_aim",
	idle_aim_empty = "idle_aim_empty",
	draw = "draw",
	holster = "holster",
	fire = "fire",
	fire_dry = "fire_dry",
	fire_aim = "fire_aim",
	fire_aim_empty = "fire_aim_empty",
	reload = "reload",
	reload_empty = "reload_empty",
}
SWEP.LuaViewmodelRecoil = false

CustomizableWeaponry:addFireSound("COTZ_GAMMA_PM_FIRE", SOUND_PATH .. "fire.wav", 1, 105)
CustomizableWeaponry:addFireSound("COTZ_GAMMA_PM_FIRE_SUPPRESSED", SOUND_PATH .. "fire_suppressed.wav", 1, 95)
CustomizableWeaponry:addReloadSound("COTZ_GAMMA_PM_DRAW", SOUND_PATH .. "draw.wav")
CustomizableWeaponry:addReloadSound("COTZ_GAMMA_PM_RELOAD", SOUND_PATH .. "reload.wav")
CustomizableWeaponry:addReloadSound("COTZ_GAMMA_PM_HOLSTER", SOUND_PATH .. "holster.wav")
CustomizableWeaponry:addReloadSound("COTZ_GAMMA_PM_RELOAD_EMPTY", SOUND_PATH .. "reload_empty.wav")

SWEP.FireSound = "COTZ_GAMMA_PM_FIRE"
SWEP.FireSoundSuppressed = "COTZ_GAMMA_PM_FIRE_SUPPRESSED"
SWEP.Sounds = {
	draw = {{time = 0, sound = "COTZ_GAMMA_PM_DRAW"}},
	reload = {{time = 0, sound = "COTZ_GAMMA_PM_RELOAD"}},
	reload_empty = {{time = 0, sound = "COTZ_GAMMA_PM_RELOAD_EMPTY"}},
	holster = {{time = 0, sound = "COTZ_GAMMA_PM_HOLSTER"}},
}

SWEP.Attachments = {{header = "Suppressor", offset = {260, -170}, atts = {"md_tundra9mm"}}}
include("cotz_gamma/ammo.lua")(SWEP)

if CLIENT then
	include("cl_hands.lua")

	SWEP.IronsightPos = Vector(-2.4619, -3.937, 1.3226)
	SWEP.IronsightAng = Vector(0, 0, 0)
	SWEP.ViewModelMovementScale = 0.8
	SWEP.MuzzleAttachmentName = "muzzle"
	SWEP.MuzzleAttachment = 1
	SWEP.WorldMuzzleAttachmentID = 1
	SWEP.WorldShellEjectionAttachmentID = 2
	SWEP.MuzzleEffect = "muzzleflash_pistol"
	SWEP.Shell = "smallshell"

	SWEP.DrawTraditionalWorldModel = false
	SWEP.WM = SWEP.WorldModel
	SWEP.WMPos = Vector(0.059, 3.86207, -0.45423)
	SWEP.WMAng = Vector(-7, 0, 180)
	SWEP.WorldAttachmentScale = 1.0292
	SWEP.WorldAttachmentShift = Vector(0.1019, -0.0041, -0.0491)
	SWEP.WorldAttachmentAngle = Angle(0, 0, 0)
	SWEP.AttachmentModelsVM = {
		md_tundra9mm = {
			model = "models/cotz/gamma/silencer/pm.mdl",
			bone = "muzzle_mount",
			pos = Vector(0, 0, 0),
			angle = Angle(0, 0, 0),
		},
	}

	local IDLE_SEQUENCES = {idle = true, idle_empty = true, idle_aim = true, idle_aim_empty = true}

	function SWEP:suppressIdleSwayWhileAiming(viewModel)
		local current = viewModel:GetSequenceName(viewModel:GetSequence())
		if not IDLE_SEQUENCES[current] then return end

		local aim = self.dt.State == CW_AIMING
		local empty = self:Clip1() == 0
		local sequence = aim and (empty and "idle_aim_empty" or "idle_aim") or (empty and "idle_empty" or "idle")
		if current == sequence then return end

		viewModel:ResetSequence(sequence)
		viewModel:SetPlaybackRate(1)
	end
end

function SWEP:Initialize()
	baseclass.Get("cw_base").Initialize(self)

	if SERVER then
		self:SetWeaponWear(100)
	end
end

function SWEP:fireAnimFunc()
	local aim = self.dt.State == CW_AIMING
	local last = self:Clip1() <= self.AmmoPerShot
	local sequence = aim and (last and "fire_aim_empty" or "fire_aim") or (last and "fire_dry" or "fire")
	self:sendWeaponAnim(sequence, self.FireAnimSpeed)
end

include("cotz_gamma/ads_recoil.lua")(SWEP)
