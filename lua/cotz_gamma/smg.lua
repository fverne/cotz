AddCSLuaFile("cotz_gamma/categories.lua")
AddCSLuaFile("cotz_gamma/ammo.lua")
AddCSLuaFile("cotz_gamma/model_setup.lua")
AddCSLuaFile("cotz_gamma/ads_recoil.lua")
AddCSLuaFile("cotz_gamma/hip_pose.lua")

local weaponCategory = include("cotz_gamma/categories.lua")
local applyAmmoVariants = include("cotz_gamma/ammo.lua")
local applyModels = include("cotz_gamma/model_setup.lua")
local applyAdsRecoil = include("cotz_gamma/ads_recoil.lua")
-- Per-gun hip placement matching the ZONA viewmodels (cotz_assets work/2026-12-10-weapon-unification).
local applyHipPose = include("cotz_gamma/hip_pose.lua")

-- Sound levels (dB) of COTZ's other CW weapons, so GAMMA shots carry as far; suppressed shots carry less far.
local FIRE_SOUND_LEVEL = 105
local SUPPRESSED_SOUND_LEVEL = 95

local VIEWMODEL_FOV = 73.5

return function(weapon, config)
	local soundPath = "cotz/gamma/" .. config.slug .. "/"
	local soundName = "COTZ_GAMMA_" .. string.upper(config.slug) .. "_"

	weapon.Base = "cw_base"
	weapon.PrintName = config.name
	weapon.Author = config.author
	weapon.Category = weaponCategory(config.ammo)
	weapon.Spawnable = true
	weapon.AdminOnly = true

	applyModels(weapon, config.slug)
	weapon.ViewModelFOV = VIEWMODEL_FOV
	weapon.AimViewModelFOV = VIEWMODEL_FOV
	weapon.ViewModelFlip = false
	weapon.UseHands = true
	if config.ironsBodygroup then
		-- 3DSS iron sights: CW switches the bodygroup to 1 (folded or no sights) while an optic is attached.
		weapon.SightBGs = {main = config.ironsBodygroup, none = 1}
	end
	weapon.Slot = 3
	weapon.HoldType = "ar2"
	weapon.NormalHoldType = "ar2"
	weapon.RunHoldType = "passive"
	weapon.FireModes = {"auto", "semi"}
	weapon.Primary = {ClipSize = config.clip, DefaultClip = config.clip, Automatic = true, Ammo = config.ammo}
	weapon.Damage = config.damage
	weapon.Shots = 1
	weapon.FireDelay = config.fireDelay
	weapon.Recoil = config.recoil
	weapon.HipSpread = config.hipSpread
	weapon.AimSpread = config.aimSpread
	weapon.VelocitySensitivity = config.velocitySensitivity
	weapon.MaxSpreadInc = config.maxSpread
	weapon.SpreadPerShot = config.spreadPerShot
	weapon.SpreadCooldown = 0.2
	weapon.WearDamage = 0.05
	weapon.WearEffect = 0.007
	weapon.SpeedDec = 0

	weapon.DeployTime = config.deploy
	weapon.HolsterTime = config.holster
	weapon.ReloadSpeed = 1
	weapon.ReloadTime = config.reload
	weapon.ReloadHalt = config.reload
	weapon.ReloadTime_Empty = config.emptyReload
	weapon.ReloadHalt_Empty = config.emptyReload
	weapon.LuaViewmodelRecoil = false

	weapon.Attachments = {{header = "Suppressor", offset = {410, -170}, atts = {"md_tundra9mm"}}}
	applyAmmoVariants(weapon)
	weapon.Animations = {
		idle = "idle",
		idle_aim = "idle_aim",
		draw = "draw",
		holster = "holster",
		fire = "fire",
		fire_aim = "fire_aim",
		reload = "reload",
		reload_empty = "reload_empty",
	}

	local shots = {}
	for index = 1, 4 do
		shots[index] = soundPath .. "fire_" .. index .. ".wav"
	end
	weapon.FireSound = soundName .. "FIRE"
	weapon.FireSoundSuppressed = soundName .. "SUPPRESSED"
	CustomizableWeaponry:addFireSound(weapon.FireSound, shots, 1, FIRE_SOUND_LEVEL)
	CustomizableWeaponry:addFireSound(weapon.FireSoundSuppressed, soundPath .. "fire_suppressed.wav", 1,
		SUPPRESSED_SOUND_LEVEL)

	weapon.Sounds = {}
	for _, name in ipairs({"draw", "holster", "reload", "reload_empty"}) do
		local cue = soundName .. string.upper(name)
		CustomizableWeaponry:addReloadSound(cue, soundPath .. name .. ".wav")
		weapon.Sounds[name] = {{time = 0, sound = cue}}
	end

	function weapon:Initialize()
		baseclass.Get("cw_base").Initialize(self)
		if SERVER then
			self:SetWeaponWear(100)
		end
	end

	function weapon:fireAnimFunc()
		self:sendWeaponAnim(self.dt.State == CW_AIMING and "fire_aim" or "fire", self.FireAnimSpeed)
	end

	applyAdsRecoil(weapon)

	if CLIENT then
		weapon.IronsightPos = config.aimPos
		weapon.IronsightAng = config.aimAng
		weapon.ViewModelMovementScale = 0.8
		weapon.MuzzleAttachmentName = "muzzle"
		weapon.MuzzleAttachment = 1
		weapon.MuzzleEffect = "muzzleflash_smg"
		weapon.Shell = "smallshell"
		weapon.ShellScale = 0.7
		weapon.DrawTraditionalWorldModel = false
		weapon.WM = weapon.WorldModel
		weapon.WMPos = config.holdPos
		weapon.WMAng = config.holdAng
		-- World meshes differ from their viewmodels in muzzle position and sometimes size or facing, so each SWEP
		-- carries its measured fit of the viewmodel muzzle frame inside the worldmodel's.
		weapon.WorldAttachmentScale = config.attachScale or 1
		weapon.WorldAttachmentShift = config.attachShift
		weapon.WorldAttachmentAngle = config.attachAngle
		weapon.AttachmentModelsVM = {
			md_tundra9mm = {
				model = "models/cotz/gamma/silencer/" .. config.slug .. ".mdl",
				bone = "muzzle_mount",
				pos = Vector(0, 0, 0),
				angle = Angle(0, 0, 0),
				worldShift = config.suppressorWorldShift,
			},
		}

		function weapon:suppressIdleSwayWhileAiming(viewModel)
			local current = viewModel:GetSequenceName(viewModel:GetSequence())
			if current ~= "idle" and current ~= "idle_aim" then return end

			local aim = self.dt.State == CW_AIMING
			local sequence = aim and "idle_aim" or "idle"
			if current ~= sequence then
				viewModel:ResetSequence(sequence)
				viewModel:SetPlaybackRate(aim and 0 or 1)
			end
		end

		applyHipPose(weapon, config.slug)
	end
end
