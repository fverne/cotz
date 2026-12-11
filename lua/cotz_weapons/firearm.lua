-- The firearm template every generated GAMMA and ZONA SWEP uses (cotz_assets work/2026-12-10-weapon-unification).
-- config.pack ("gamma" unless set) only chooses where the gun's files live and which per-gun hold data applies;
-- every behaviour is shared, so a fix here reaches both packs.
AddCSLuaFile("cotz_gamma/categories.lua")
AddCSLuaFile("cotz_gamma/actions.lua")
AddCSLuaFile("cotz_gamma/ammo.lua")
AddCSLuaFile("cotz_gamma/model_setup.lua")
AddCSLuaFile("cotz_gamma/ads_recoil.lua")
AddCSLuaFile("cotz_gamma/hip_pose.lua")
AddCSLuaFile("cotz_zona/viewmodel_offsets.lua")
AddCSLuaFile("cotz_weapons/aim_clearance.lua")

local weaponCategory = include("cotz_gamma/categories.lua")
local applyAction = include("cotz_gamma/actions.lua")
local applyAmmoVariants = include("cotz_gamma/ammo.lua")
local applyGammaModels = include("cotz_gamma/model_setup.lua")
local applyAdsRecoil = include("cotz_gamma/ads_recoil.lua")
-- Per-gun hip placement of GAMMA viewmodels, matching the ZONA viewmodels (weapon-unification task).
local applyHipPose = include("cotz_gamma/hip_pose.lua")
-- Per-gun push of ZONA viewmodels away from the eye (cotz_assets work/2026-12-09-viewmodel-distance).
local VIEW_OFFSETS = include("cotz_zona/viewmodel_offsets.lua")
-- Per-gun push away from the eye while aiming, for guns whose hands or gun reach the viewmodel near plane at the
-- sights (cotz_assets work/2026-12-10-weapon-unification/scripts/view_clearance.py). Keyed pack_slug.
local AIM_CLEARANCE = include("cotz_weapons/aim_clearance.lua")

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
-- ZONA's meshes sit closer to and higher than GAMMA's. Hip height matches GAMMA's median; no roll is added.
local VIEW_DOWN = 0.8
local VIEW_PUSH_SPEED = 20
-- Cycle at which a non-looping sequence can hand over to idle.
local IDLE_TAKEOVER_CYCLE = 0.99
local STATE_SUFFIXES = {"_empty", "_one"}
-- Sound levels (dB) of COTZ's other CW weapons, so these shots carry as far; suppressed shots carry less far.
local FIRE_SOUND_LEVEL = 105
local SUPPRESSED_SOUND_LEVEL = 95

-- Where each pack's files live, and its per-gun hold data.
local PACKS = {
	gamma = {
		-- models/cotz/gamma/view/c_<slug>.mdl and world/w_<slug>.mdl, or a variant's shared model and skin.
		models = function(weapon, config)
			applyGammaModels(weapon, config.slug)
		end,
		suppressor = function(config)
			return "models/cotz/gamma/silencer/" .. config.slug .. ".mdl"
		end,
		-- The fitted hip pose; a gun without one keeps the older hipRoll.
		hold = function(weapon, config)
			return applyHipPose(weapon, config.slug)
		end,
	},
	zona = {
		-- models/cotz/zona/<slug>/c_<slug>.mdl (c_ marks a viewmodel with hands) and w_<slug>.mdl.
		models = function(weapon, config)
			local path = "models/cotz/zona/" .. config.slug .. "/"
			weapon.ViewModel = path .. "c_" .. config.slug .. ".mdl"
			weapon.WorldModel = path .. "w_" .. config.slug .. ".mdl"
		end,
		suppressor = function(config)
			return "models/cotz/zona/" .. config.slug .. "/silencer.mdl"
		end,
		hold = function(weapon, config)
			local viewOffset = VIEW_OFFSETS[config.slug] or VIEW_OFFSETS.default
			local applyOffset = weapon.applyOffsetToVM
			function weapon:applyOffsetToVM()
				if applyOffset then
					applyOffset(self)
				else
					baseclass.Get("cw_base").applyOffsetToVM(self)
				end

				local viewModel = self.CW_VM
				if not IsValid(viewModel) then return end

				-- Move the whole viewmodel away from the eye along the view axis (sights stay on it), and lower it
				-- at the hip. The customization pose positions the gun itself, so it is left alone.
				local state = self.dt.State
				local aiming = state == CW_AIMING
				local forward = state == CW_CUSTOMIZE and 0 or (aiming and viewOffset.ads or viewOffset.hip)
				local down = (aiming or state == CW_CUSTOMIZE) and 0 or VIEW_DOWN
				local step = FrameTime() * VIEW_PUSH_SPEED
				self.cotzViewForward = math.Approach(self.cotzViewForward or forward, forward, step)
				self.cotzViewDown = math.Approach(self.cotzViewDown or down, down, step)
				local eyeAngles = EyeAngles()
				viewModel:SetPos(viewModel:GetPos() + eyeAngles:Forward() * self.cotzViewForward
					- eyeAngles:Up() * self.cotzViewDown)
			end

			-- The pushed pose does not replace hipRoll.
			return false
		end,
	},
}

local function applyHipRoll(weapon, config)
	local applyOffset = weapon.applyOffsetToVM
	function weapon:applyOffsetToVM()
		if applyOffset then
			applyOffset(self)
		else
			baseclass.Get("cw_base").applyOffsetToVM(self)
		end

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

-- Moves the viewmodel forward along the eye axis while aiming; the sights stay on the axis.
local function applyAimClearance(weapon, push)
	local applyOffset = weapon.applyOffsetToVM
	function weapon:applyOffsetToVM()
		if applyOffset then
			applyOffset(self)
		else
			baseclass.Get("cw_base").applyOffsetToVM(self)
		end

		local viewModel = self.CW_VM
		if not IsValid(viewModel) then return end

		local target = self.dt.State == CW_AIMING and push or 0
		local forward = math.Approach(self.cotzAimClearance or target, target, FrameTime() * VIEW_PUSH_SPEED)
		self.cotzAimClearance = forward
		if forward == 0 then return end

		viewModel:SetPos(viewModel:GetPos() + EyeAngles():Forward() * forward)
	end
end

return function(weapon, config)
	weapon.CotzSourceOptics = config.optics
	local pack = config.pack or "gamma"
	local files = PACKS[pack]
	local soundPath = "cotz/" .. pack .. "/" .. config.slug .. "/"
	local soundName = string.upper("cotz_" .. pack .. "_" .. config.slug .. "_")

	for field, value in pairs(config.tuning) do
		weapon[field] = value
	end
	weapon.Base = "cw_base"
	weapon.PrintName = config.name
	weapon.Author = config.author
	weapon.Category = config.category or weaponCategory(config.primary.Ammo)
	weapon.Spawnable = true
	weapon.AdminOnly = true
	weapon.Primary = config.primary
	weapon.FireModes = config.fireModes
	weapon.FireModeDelays = config.fireModeDelays
	files.models(weapon, config)
	weapon.ViewModelFOV = config.fov
	weapon.AimViewModelFOV = config.fov
	weapon.ViewModelFlip = false
	weapon.UseHands = true
	-- An integrated optic: zoom and reticle for cw_base/cl_cotzintegratedscope.lua.
	weapon.CotzFixedScope = config.scope
	if config.scope and pack == "zona" then
		-- ZONA's magnified optics draw through the model's lens render target (cl_cotzintegratedscope.lua).
		weapon.CotzFixedScope = table.Merge(table.Copy(config.scope), {renderTarget = true})
	end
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
	-- Seconds into each draw sequence when the gun is ready (cw_base GetDeployReadyTime): the config's, else the
	-- measured table for the viewmodel (model_setup.lua); `ready` is a single time for every draw.
	weapon.DeployReadyTimes = config.readyTimes or weapon.DeployReadyTimes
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

	-- A sequence chaining two source clips (an empty start's open and first shell) plays each clip's sound.
	for sequence, events in pairs(config.cueEvents or {}) do
		local list = weapon.Sounds[sequence] or {}
		for _, event in ipairs(events) do
			list[#list + 1] = {time = event.time, sound = soundName .. string.upper(event.cue)}
		end
		weapon.Sounds[sequence] = list
	end

	-- State variants (draw_empty, holster_one, reload_start_empty) play their base animation's handling sound unless
	-- they have their own, and a base without one plays its empty variant's.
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
			weapon.CotzEmbeddedSuppressor = config.suppressor
			-- Some guns animate the muzzle away from the suppressor's own bone; the offset follows it.
			weapon.AttachmentModelsVM[config.suppressor] = {
				model = files.suppressor(config),
				bone = "muzzle_mount",
				pos = config.suppressorPos or Vector(),
				angle = config.suppressorAng or Angle(),
				worldShift = config.suppressorWorldShift,
			}
		end
		-- The packs' lens discs map the render target upright, so md_pso1 must not turn its reticle.
		weapon.PSO1ReticleRoll = 0
		-- Optics mounted as on this gun's own variant. The profile offers them in the Sight slot.
		for _, optic in ipairs(config.optics or {}) do
			weapon.AttachmentModelsVM[optic.id] = {
				model = optic.model,
				size = optic.size,
				bone = "muzzle_mount",
				pos = optic.pos,
				angle = optic.angle,
				lensMaterial = optic.lensMaterial,
				cotzAimPos = optic.aimPos,
				cotzAimAng = optic.aimAng,
			}
			weapon[optic.aimField .. "Pos"] = optic.aimPos
			weapon[optic.aimField .. "Ang"] = optic.aimAng
			if optic.align then
				-- Level the picture-in-picture view with the rolled sight line.
				weapon[optic.align] = {right = 0, up = 0, forward = -optic.aimAng.z}
			end
		end
		-- Authored alternative aims for the double-tap Use backup pose (cw_base/cl_cotzbackupaim.lua): one for the
		-- iron sights, and per optic, e.g. a piggyback or canted dot that the source's mounted variant carries.
		weapon.CotzIronBackupPos = config.backupAimPos
		weapon.CotzIronBackupAng = config.backupAimAng
		weapon.BackupSights = config.backupSights

		if not files.hold(weapon, config) and config.hipRoll then
			applyHipRoll(weapon, config)
		end

		local aimPush = AIM_CLEARANCE[pack .. "_" .. config.slug]
		if aimPush then
			applyAimClearance(weapon, aimPush)
		end
	end

	-- Tube, break-action, revolver, launcher and integrated-optic guns.
	if config.action then
		applyAction(weapon, config)
	end

	if CLIENT then
		local idleSequences = {}
		for name, sequence in pairs(weapon.Animations) do
			if name:sub(1, 4) == "idle" then
				idleSequences[sequence] = true
			end
		end

		-- Aiming takes over from any finished sequence so the sights line up after draw, reload or hip fire.
		-- On release, switch out of aim-only clips immediately. Shared shot clips can play through at the hip.
		function weapon:suppressIdleSwayWhileAiming(viewModel)
			local current = viewModel:GetSequenceName(viewModel:GetSequence())
			local aim = self.dt.State == CW_AIMING
			local animations = self.Animations
			if not idleSequences[current] then
				local aimedShot = current == animations.fire_aim or current == animations.fire_aim_last
				local sharedShot = current == animations.fire_last or (aimedShot and current == animations.fire)
				if aim or sharedShot then
					if viewModel:GetCycle() < IDLE_TAKEOVER_CYCLE then return end
				elseif not aimedShot then
					return
				end
			end

			local name = aim and "idle_aim" or "idle"
			local clip = self:Clip1()
			local suffix = clip == 0 and "_empty" or (clip == 1 and "_one")
			local sequence = suffix and animations[name .. suffix] or animations[name]
			if sequence and current ~= sequence then
				viewModel:ResetSequence(sequence)
				viewModel:SetPlaybackRate(aim and 0 or 1)
			end
		end
	end

	-- Tube-loaded launchers without the launcher action (ZONA's M79 and RG-6) fire a projectile.
	if config.projectile and config.action ~= "launcher" then
		function weapon:FireBullet()
			if not SERVER then return end

			baseclass.Get("cw_anomaly_gun_base").SpawnAnomalyProjectile(self, config.projectile.id,
				config.projectile.velocity)
		end
	end
end
