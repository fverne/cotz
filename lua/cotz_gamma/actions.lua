-- Action-specific behaviour for generated GAMMA SWEPs, applied after magazine.lua's common setup.
-- config.animations maps CW's logical names to compiled sequences; GAMMA weapons that share a clip
-- between two names compile it once. Engine references: xray-monolith WeaponMagazined, WeaponShotgun,
-- weaponBM16 and WeaponRPG7.

-- Logical animations with GAMMA state variants: "_empty" with no rounds loaded, "_one" for a
-- break-action with one shell left.
local STATE_VARIANTS = {idle = true, idle_aim = true, draw = true, holster = true}

local function stateAnimation(weapon, name)
	local clip = weapon:Clip1()
	local suffix = clip == 0 and "_empty" or (clip == 1 and "_one")
	if suffix and weapon.Animations[name .. suffix] then
		return name .. suffix
	end

	return name
end

local function applyTube(weapon, config)
	local timings = config.timings
	weapon.ShotgunReload = true
	weapon.ReloadStartTime = timings.reload_start
	weapon.InsertShellTime = timings.insert
	weapon.ReloadFinishWait = timings.reload_end
	weapon.ReloadStartTime_Empty = timings.reload_start_empty
	weapon.ReloadFinishWait_Empty = timings.reload_end_empty
	-- WeaponShotgun always plays anm_close after the last cartridge.
	weapon.AlwaysPlayReloadEnd = true

	if config.startLoadsRound then
		-- GAMMA's empty start loads the first shell itself; a pump or bolt then chambers it.
		weapon.ReloadStartLoadsRound_Empty = true
		weapon.ReloadStartChambersRound_Empty = weapon.Chamberable
	end
end

local function applyLauncher(weapon, config)
	local projectile = config.projectile

	function weapon:FireBullet()
		if not SERVER then return end

		baseclass.Get("cw_anomaly_gun_base").SpawnAnomalyProjectile(self, projectile.id, projectile.velocity)
	end

	if not CLIENT or not projectile.bone then return end

	-- CWeaponRPG7 hides the loaded rocket while the tube is empty; the reload shows it being inserted.
	local applyOffset = weapon.applyOffsetToVM
	function weapon:applyOffsetToVM()
		if applyOffset then
			applyOffset(self)
		else
			baseclass.Get("cw_base").applyOffsetToVM(self)
		end

		local viewModel = self.CW_VM
		if not IsValid(viewModel) then return end

		local bone = viewModel:LookupBone(projectile.bone)
		if not bone then return end

		local shown = self:Clip1() > 0 or self.IsReloading
		viewModel:ManipulateBoneScale(bone, shown and Vector(1, 1, 1) or Vector(0, 0, 0))
	end
end

local function applyScope(weapon, scope)
	-- cw_base/cl_cotzintegratedscope.lua renders this through the viewmodel's lense_rt material.
	weapon.AnomalyScopeZoom = scope.zoom
	weapon.AnomalyReticle = scope.reticle or "cw2/reticles/scope_leo"
	if scope.zoom > 1 then
		weapon.OverrideAimMouseSens = 1 / scope.zoom
		weapon.SimpleTelescopicsFOV = 70
		weapon.BlurOnAim = true
	end
end

return function(weapon, config)
	weapon.Animations = table.Copy(config.animations)

	local action = config.action
	if action == "tube" then
		applyTube(weapon, config)
	elseif action == "break" or action == "revolver" then
		-- A break-action or revolver has no separate chamber to top up.
		weapon.Chamberable = false
	elseif action == "launcher" then
		weapon.Chamberable = false
		applyLauncher(weapon, config)
	end

	if config.scope then
		applyScope(weapon, config.scope)
	end

	function weapon:playAnim(anim, speed, cycle, entity)
		entity = entity or self.CW_VM
		if entity == self.CW_VM and STATE_VARIANTS[anim] then
			anim = stateAnimation(self, anim)
		end

		return baseclass.Get("cw_base").playAnim(self, anim, speed, cycle, entity)
	end

	function weapon:fireAnimFunc()
		-- Called before CW takes the round, so one round left means this shot empties the weapon.
		local name = self.dt.State == CW_AIMING and "fire_aim" or "fire"
		if self:Clip1() <= 1 then
			if self.Animations[name .. "_last"] then
				name = name .. "_last"
			elseif self.Animations.fire_last then
				name = "fire_last"
			end
		end

		self:sendWeaponAnim(name, self.FireAnimSpeed)
	end

	if not CLIENT then return end

	local idleSequences = {}
	for name, sequence in pairs(weapon.Animations) do
		if name:sub(1, 4) == "idle" then
			idleSequences[sequence] = true
		end
	end

	function weapon:suppressIdleSwayWhileAiming(viewModel)
		local current = viewModel:GetSequenceName(viewModel:GetSequence())
		if not idleSequences[current] then return end

		local aim = self.dt.State == CW_AIMING
		local logical = stateAnimation(self, aim and "idle_aim" or "idle")
		local sequence = self.Animations[logical]
		if current ~= sequence then
			viewModel:ResetSequence(sequence)
			viewModel:SetPlaybackRate(aim and 0 or 1)
		end
	end
end
