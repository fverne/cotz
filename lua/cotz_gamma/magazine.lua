AddCSLuaFile("cotz_gamma/categories.lua")
AddCSLuaFile("cotz_gamma/actions.lua")
AddCSLuaFile("cotz_gamma/ammo.lua")
AddCSLuaFile("cotz_gamma/model_setup.lua")
AddCSLuaFile("cotz_gamma/ads_recoil.lua")
AddCSLuaFile("cotz_gamma/hip_pose.lua")

local weaponCategory = include("cotz_gamma/categories.lua")
local applyAction = include("cotz_gamma/actions.lua")
local applyAmmoVariants = include("cotz_gamma/ammo.lua")
local applyModels = include("cotz_gamma/model_setup.lua")
local applyAdsRecoil = include("cotz_gamma/ads_recoil.lua")
-- Per-gun hip placement matching the ZONA viewmodels (cotz_assets work/2026-12-10-weapon-unification).
local applyHipPose = include("cotz_gamma/hip_pose.lua")

local ANIMATIONS = {
	idle = "idle",
	idle_aim = "idle_aim",
	draw = "draw",
	holster = "holster",
	fire = "fire",
	fire_aim = "fire_aim",
	reload = "reload",
	reload_empty = "reload_empty",
}

local HIP_ROLL_SPEED = 120
local STATE_SUFFIXES = {"_empty", "_one"}
-- Sound levels (dB) of COTZ's other CW weapons, so GAMMA shots carry as far; suppressed shots carry less far.
local FIRE_SOUND_LEVEL = 105
local SUPPRESSED_SOUND_LEVEL = 95

return function(weapon, config)
	local soundPath = "cotz/gamma/" .. config.slug .. "/"
	local soundName = "COTZ_GAMMA_" .. string.upper(config.slug) .. "_"

	for field, value in pairs(config.tuning) do
		weapon[field] = value
	end
	weapon.Base = "cw_base"
	weapon.PrintName = config.name
	weapon.Author = config.author
	weapon.Category = weaponCategory(config.primary.Ammo)
	weapon.Spawnable = true
	weapon.AdminOnly = true
	weapon.Primary = config.primary
	weapon.FireModes = config.fireModes
	weapon.FireModeDelays = config.fireModeDelays
	applyModels(weapon, config.slug)
	weapon.ViewModelFOV = config.fov
	weapon.AimViewModelFOV = config.fov
	weapon.ViewModelFlip = false
	weapon.UseHands = true
	weapon.CotzFixedScope = config.scope
	if config.ironsBodygroup then
		-- 3DSS iron sights: CW switches the bodygroup to 1 (folded or no sights) while an optic is attached.
		weapon.SightBGs = {main = config.ironsBodygroup, none = 1}
	end
	-- The viewmodel animates GAMMA's hand rig, so cw_cotz_gamma_pm/cl_hands.lua swaps in matching c_hands.
	weapon.CotzGammaHands = true
	weapon.SpeedDec = config.tuning.SpeedDec or 0
	weapon.LuaViewmodelRecoil = false
	weapon.ReloadSpeed = 1
	weapon.DeployTime = config.deploy
	weapon.DeployTime_Empty = config.emptyDeploy
	weapon.DeployReadyTime = config.ready
	weapon.HolsterTime = config.holster
	weapon.ReloadTime = config.reload
	weapon.ReloadHalt = config.reload
	weapon.ReloadTime_Empty = config.emptyReload
	weapon.ReloadHalt_Empty = config.emptyReload
	weapon.Animations = table.Copy(ANIMATIONS)
	weapon.Attachments = {}

	local shots = {}
	for index, name in ipairs(config.shots) do
		shots[index] = soundPath .. name .. ".wav"
	end
	weapon.FireSound = soundName .. "FIRE"
	CustomizableWeaponry:addFireSound(weapon.FireSound, shots, 1, FIRE_SOUND_LEVEL)
	if config.suppressor then
		weapon.Attachments[1] = {header = "Suppressor", offset = {410, -170}, atts = {config.suppressor}}
		weapon.FireSoundSuppressed = soundName .. "SUPPRESSED"
		CustomizableWeaponry:addFireSound(weapon.FireSoundSuppressed, soundPath .. "fire_suppressed.wav", 1,
			SUPPRESSED_SOUND_LEVEL)
	end
	applyAmmoVariants(weapon)

	weapon.Sounds = {}
	for _, name in ipairs(config.cues) do
		local cue = soundName .. string.upper(name)
		CustomizableWeaponry:addReloadSound(cue, soundPath .. name .. ".wav")
		weapon.Sounds[name] = {{time = 0, sound = cue}}
	end

	-- A sequence chaining two GAMMA clips (an empty start's open and first shell) plays each clip's sound.
	for sequence, events in pairs(config.cueEvents or {}) do
		local list = weapon.Sounds[sequence] or {}
		for _, event in ipairs(events) do
			list[#list + 1] = {time = event.time, sound = soundName .. string.upper(event.cue)}
		end
		weapon.Sounds[sequence] = list
	end

	-- GAMMA's state variants (draw_empty, holster_one, reload_start_empty) play their base animation's handling
	-- sound unless they have their own, and a base without one plays its empty variant's.
	local handling = table.GetKeys(weapon.Sounds)
	for _, name in ipairs(handling) do
		for _, suffix in ipairs(STATE_SUFFIXES) do
			local base = string.match(name, "^(.+)" .. suffix .. "$")
			if base then
				weapon.Sounds[base] = weapon.Sounds[base] or weapon.Sounds[name]
			else
				weapon.Sounds[name .. suffix] = weapon.Sounds[name .. suffix] or weapon.Sounds[name]
			end
		end
	end

	if config.boltTime then
		local boltSound = soundName .. "BOLT"
		CustomizableWeaponry:addRegularSound(boltSound, soundPath .. "bolt.wav", 70)
		weapon.Sounds.fire = {{time = config.boltTime, sound = boltSound}}
		weapon.Sounds.fire_aim = weapon.Sounds.fire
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
		weapon.MuzzleEffect = config.muzzleEffect
		weapon.Shell = config.shell
		weapon.ShellScale = config.shellScale
		weapon.DrawTraditionalWorldModel = false
		weapon.WM = weapon.WorldModel
		weapon.WMPos = config.holdPos
		weapon.WMAng = config.holdAng
		-- World meshes differ from their viewmodels in muzzle position and sometimes size or facing, so each SWEP
		-- carries its measured fit of the viewmodel muzzle frame inside the worldmodel's.
		weapon.WorldAttachmentScale = config.attachScale or 1
		weapon.WorldAttachmentShift = config.attachShift
		weapon.WorldAttachmentAngle = config.attachAngle
		weapon.AttachmentModelsVM = {}
		if config.suppressor then
			-- Some GAMMA guns animate the muzzle away from the suppressor's own bone; the offset follows it.
			weapon.AttachmentModelsVM[config.suppressor] = {
				model = "models/cotz/gamma/silencer/" .. config.slug .. ".mdl",
				bone = "muzzle_mount",
				pos = config.suppressorPos or Vector(),
				angle = config.suppressorAng or Angle(),
				worldShift = config.suppressorWorldShift,
			}
		end
		-- GAMMA lens discs map the render target upright, so md_pso1 must not turn its reticle.
		weapon.PSO1ReticleRoll = 0
		-- GAMMA optics mounted as on this gun's own variant. The profile offers them in the Sight slot.
		for _, optic in ipairs(config.optics or {}) do
			weapon.AttachmentModelsVM[optic.id] = {
				model = optic.model,
				size = optic.size,
				bone = "muzzle_mount",
				pos = optic.pos,
				angle = optic.angle,
				lensMaterial = optic.lensMaterial,
			}
			weapon[optic.aimField .. "Pos"] = optic.aimPos
			weapon[optic.aimField .. "Ang"] = optic.aimAng
			if optic.align then
				-- Level the picture-in-picture view with the rolled sight line.
				weapon[optic.align] = {right = 0, up = 0, forward = -optic.aimAng.z}
			end
		end

		-- The fitted hip pose replaces the older hipRoll; guns without one keep it.
		if not applyHipPose(weapon, config.slug) and config.hipRoll then
			function weapon:applyOffsetToVM()
				baseclass.Get("cw_base").applyOffsetToVM(self)

				local viewModel = self.CW_VM
				if not IsValid(viewModel) then return end

				local target = self.dt.State == CW_AIMING and 0 or config.hipRoll
				local roll = math.Approach(self.cotzGammaHipRoll or target, target, FrameTime() * HIP_ROLL_SPEED)
				self.cotzGammaHipRoll = roll
				if roll == 0 then return end

				local angle = viewModel:GetAngles()
				local right, up = angle:Right(), angle:Up()
				angle:RotateAroundAxis(angle:Forward(), roll)
				-- Keep the barrel position fixed while the complete viewmodel rolls.
				local shift = (angle:Right() - right) * config.hipPivot.y + (up - angle:Up()) * config.hipPivot.z
				viewModel:SetPos(viewModel:GetPos() + shift)
				viewModel:SetAngles(angle)
			end
		end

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
	end

	-- Tube, break-action, revolver and launcher ports (gamma-remaining-guns).
	if config.action then
		applyAction(weapon, config)
	end
end
