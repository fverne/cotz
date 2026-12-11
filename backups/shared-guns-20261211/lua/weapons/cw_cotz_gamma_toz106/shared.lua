AddCSLuaFile()
AddCSLuaFile("cotz_gamma/ads_recoil.lua")
AddCSLuaFile("cotz_gamma/draw_ready_times.lua")

local MODEL_PATH = "models/cotz/gamma/toz106/"
local SOUND_PATH = "cotz/gamma/toz106/"
local RELOAD_TIME = 128 / 30
local EMPTY_RELOAD_TIME = 175 / 30
local VIEWMODEL_FOV = 73.5

SWEP.Base = "cw_base"
SWEP.PrintName = "GAMMA TOZ-106"
SWEP.Category = "GAMMA Weapons (20 Gauge)"
SWEP.Author = "Boomsticks and Sharpsticks (Mich), 3DSS for GAMMA (Redotix99, Andtheherois, party50), THAP (IENCE), Oleh's Weapons Sounds Tweaks and Fixes"
SWEP.Spawnable = true
SWEP.AdminOnly = true

SWEP.ViewModel = "models/cotz/gamma/view/c_toz106.mdl"
SWEP.WorldModel = "models/cotz/gamma/world/w_toz106.mdl"
SWEP.DeployReadyTimes = include("cotz_gamma/draw_ready_times.lua")[SWEP.ViewModel]
SWEP.ViewModelFOV = VIEWMODEL_FOV
SWEP.AimViewModelFOV = VIEWMODEL_FOV
SWEP.ViewModelFlip = false
SWEP.UseHands = true

SWEP.Slot = 3
SWEP.HoldType = "ar2"
SWEP.NormalHoldType = "ar2"
SWEP.RunHoldType = "passive"
SWEP.FireModes = {"bolt"}
SWEP.Primary = {ClipSize = 2, DefaultClip = 2, Automatic = false, Ammo = "20x70MM"}
SWEP.Chamberable = true
SWEP.Damage = 32
SWEP.Shots = 5
SWEP.ClumpSpread = 0.014
SWEP.FireDelay = 1.7142857
SWEP.GlobalDelayOnShoot = 1.1
SWEP.Recoil = 4.5
SWEP.HipSpread = 0.08
SWEP.AimSpread = 0.005
SWEP.VelocitySensitivity = 0.5
SWEP.MaxSpreadInc = 0.1
SWEP.SpreadPerShot = 0.06
SWEP.SpreadCooldown = 0.2
SWEP.WearDamage = 0.33
SWEP.WearEffect = 0.005
SWEP.SpeedDec = 10

SWEP.DeployTime = 1
SWEP.HolsterTime = 0.5
SWEP.ReloadSpeed = 1
SWEP.ReloadTime = RELOAD_TIME
SWEP.ReloadHalt = RELOAD_TIME
SWEP.ReloadTime_Empty = EMPTY_RELOAD_TIME
SWEP.ReloadHalt_Empty = EMPTY_RELOAD_TIME
SWEP.LuaViewmodelRecoil = false

SWEP.Attachments = {{header = "Sight", offset = {400, -175}, atts = {"cw_anomaly_mosin"}}}
SWEP.Animations = {
	idle = "idle",
	idle_empty = "idle_empty",
	idle_aim = "idle_aim",
	idle_aim_empty = "idle_aim_empty",
	draw = "draw",
	draw_empty = "draw_empty",
	holster = "holster",
	holster_empty = "holster_empty",
	fire = "fire",
	fire_empty = "fire_empty",
	fire_aim = "fire_aim",
	fire_aim_empty = "fire_aim_empty",
	reload = "reload",
	reload_empty = "reload_empty",
}

local fireSounds = {}
for index = 1, 4 do
	fireSounds[index] = SOUND_PATH .. "fire_" .. index .. ".wav"
end
CustomizableWeaponry:addFireSound("COTZ_GAMMA_TOZ106_FIRE", fireSounds, 1, 105)
-- The bolt cue plays over the report, so it uses the regular sound channel.
CustomizableWeaponry:addRegularSound("COTZ_GAMMA_TOZ106_CYCLE", SOUND_PATH .. "cycle.wav", 70)
CustomizableWeaponry:addReloadSound("COTZ_GAMMA_TOZ106_DRAW", SOUND_PATH .. "draw.wav")
CustomizableWeaponry:addReloadSound("COTZ_GAMMA_TOZ106_HOLSTER", SOUND_PATH .. "holster.wav")
CustomizableWeaponry:addReloadSound("COTZ_GAMMA_TOZ106_RELOAD", SOUND_PATH .. "reload.wav")
CustomizableWeaponry:addReloadSound("COTZ_GAMMA_TOZ106_RELOAD_EMPTY", SOUND_PATH .. "reload_empty.wav")

SWEP.FireSound = "COTZ_GAMMA_TOZ106_FIRE"
SWEP.Sounds = {
	fire = {{time = 0, sound = "COTZ_GAMMA_TOZ106_CYCLE"}},
	fire_empty = {{time = 0, sound = "COTZ_GAMMA_TOZ106_CYCLE"}},
	fire_aim = {{time = 0, sound = "COTZ_GAMMA_TOZ106_CYCLE"}},
	fire_aim_empty = {{time = 0, sound = "COTZ_GAMMA_TOZ106_CYCLE"}},
	draw = {{time = 0, sound = "COTZ_GAMMA_TOZ106_DRAW"}},
	draw_empty = {{time = 0, sound = "COTZ_GAMMA_TOZ106_DRAW"}},
	holster = {{time = 0, sound = "COTZ_GAMMA_TOZ106_HOLSTER"}},
	holster_empty = {{time = 0, sound = "COTZ_GAMMA_TOZ106_HOLSTER"}},
	reload = {{time = 0, sound = "COTZ_GAMMA_TOZ106_RELOAD"}},
	reload_empty = {{time = 0, sound = "COTZ_GAMMA_TOZ106_RELOAD_EMPTY"}},
}

if CLIENT then
	SWEP.IronsightPos = Vector(-1.8972, -2.3618, 1.5194)
	SWEP.IronsightAng = Vector(-0.0633, -0.0039, 0.5256)
	SWEP.cw_anomaly_mosinPos = Vector(-1.696, 2.25, 0.85)
	SWEP.cw_anomaly_mosinAng = Vector(-0.002, -0.004, 0.526)
	SWEP.ViewModelMovementScale = 0.8
	SWEP.MuzzleAttachmentName = "muzzle"
	SWEP.MuzzleAttachment = 1
	SWEP.WorldMuzzleAttachmentID = 1
	SWEP.WorldShellEjectionAttachmentID = 2
	SWEP.MuzzleEffect = "muzzleflash_m3"
	SWEP.Shell = "shotshell"
	SWEP.ShellDelay = 0.46
	SWEP.ShellScale = 0.7

	SWEP.DrawTraditionalWorldModel = false
	SWEP.WM = SWEP.WorldModel
	SWEP.WMPos = Vector(0.059, 3.833, -0.65573)
	SWEP.WMAng = Vector(-10, 0, 180)
	SWEP.WorldAttachmentScale = 1.3613
	SWEP.WorldAttachmentShift = Vector(-0.0008, -0.0015, -0.0022)
	SWEP.WorldAttachmentAngle = Angle(0, 0, 0)
	SWEP.AttachmentModelsVM = {
		cw_anomaly_mosin = {
			model = MODEL_PATH .. "pu.mdl",
			bone = "pu_mount",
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
		if current ~= sequence then
			viewModel:ResetSequence(sequence)
			viewModel:SetPlaybackRate(aim and 0 or 1)
		end
	end
end

function SWEP:Initialize()
	baseclass.Get("cw_base").Initialize(self)

	if SERVER then
		self:SetWeaponWear(100)
	end
end

function SWEP:GetDrawAnimation()
	return self:Clip1() == 0 and "draw_empty" or "draw"
end

function SWEP:holsterAnimFunc()
	self:sendWeaponAnim(self:Clip1() == 0 and "holster_empty" or "holster")
end

function SWEP:fireAnimFunc()
	local aim = self.dt.State == CW_AIMING
	local last = self:Clip1() <= self.AmmoPerShot
	local sequence = aim and (last and "fire_aim_empty" or "fire_aim") or (last and "fire_empty" or "fire")
	self:sendWeaponAnim(sequence, self.FireAnimSpeed)
end

include("cotz_gamma/ads_recoil.lua")(SWEP)
