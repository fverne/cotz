local function CW20_RenderScene(origin, angles, fov)
	local ply = LocalPlayer()
	local wep = ply:GetActiveWeapon()

	-- Scope views share a render target. A nested view must not draw another scope into it.
	if IsValid(wep) and wep.CW20Weapon and wep.ScopeRT and render.GetRenderTarget() ~= wep.ScopeRT then
		-- this is the weapon's render target func
		if wep.RenderTargetFunc then
			wep.RenderTargetFunc(wep)
		end

		wep:DrawCotzIntegratedScope(origin, angles, fov)
		wep:DrawCotzLensScope(origin, angles, fov)

		-- this is some attachment's render target func
		if wep.renderTargetFunc then
			wep.renderTargetFunc(wep, origin, angles, wep:GetCotzLegacyAttachmentLens())
		end

		-- ...amazing, isn't it?
	end
end

hook.Add("RenderScene", "CW20_RenderScene", CW20_RenderScene)

local function CW20_PostDrawViewModel()
	local ply = LocalPlayer()
	local wep = ply:GetActiveWeapon()

	if not IsValid(wep) or not wep.CW20Weapon then
		return
	end

	render.SetBlend(1)

	wep:processBlur()
	wep:performViewmodelMovement()
	wep:drawViewModel()
end

hook.Add("PostDrawViewModel", "CW20_PostDrawViewModel", CW20_PostDrawViewModel)

local RELOAD_GESTURE_SLOT = GESTURE_SLOT_ATTACK_AND_RELOAD

-- GMod's male and female reload_shotgun have 80 frames. Shells seat at frames 23 and 29.
-- Frames 26 and 33 have similar hand poses and enclose only the second insert. The pump is at frame 54.
local SHOTGUN_GESTURE_FRAMES = {
	open = {0, 15},
	openingInsert = {0, 26},
	firstInsert = {15, 26},
	insert = {26, 33},
	close = {33, 52},
	pump = {33, 79},
}
local SHOTGUN_LAST_FRAME = 79

local function selectReloadSequence(client)
	if client.ixAnimModelClass and client.ixAnimModelClass ~= "player" then
		local animation = client.ixAnimTable
		return client:SelectWeightedSequence(animation and animation.reload or ACT_GESTURE_RELOAD_SMG1)
	end

	local activity = client:IsFlagSet(FL_ANIMDUCKING) and ACT_MP_RELOAD_CROUCH or ACT_MP_RELOAD_STAND
	local translated = client:TranslateWeaponActivity(activity)
	return client:SelectWeightedSequence(translated ~= activity and translated or ACT_HL2MP_GESTURE_RELOAD)
end

local function stopReloadGesture(client, gesture, now)
	if gesture.frames then
		if client:GetLayerSequence(RELOAD_GESTURE_SLOT) ~= gesture.sequence then return end

		-- Resetting a Source gesture can run its remaining events. The base layer has no sound events.
		local baseLayer = client:LookupSequence("reload_shotgun_base_layer")
		if baseLayer >= 0 then
			client:AnimSetGestureSequence(RELOAD_GESTURE_SLOT, baseLayer)
		end
	elseif now >= gesture.endTime or gesture.sequence < 0 then
		return
	end

	client:AnimResetGestureSlot(RELOAD_GESTURE_SLOT)
end

local function updateReloadGesture(client)
	local weapon = client:GetActiveWeapon()
	local endTime = IsValid(weapon) and weapon.GetReloadGestureEnd and weapon:GetReloadGestureEnd() or 0
	local gesture = client.cotzReloadGesture
	if endTime == 0 and not gesture then return end

	local now = CurTime()
	if now >= endTime or not client:Alive() then
		if gesture then
			stopReloadGesture(client, gesture, now)
			client.cotzReloadGesture = nil
		end

		return
	end

	local startTime = weapon:GetReloadGestureStart()
	if endTime <= startTime then return end

	if not gesture or gesture.weapon ~= weapon or gesture.startTime ~= startTime then
		local stage = weapon:GetReloadGestureStage()
		local frames = SHOTGUN_GESTURE_FRAMES[stage]
		local sequence = frames and client:LookupSequence("reload_shotgun") or -1
		if sequence < 0 then
			frames = nil
			if stage ~= "close" and stage ~= "pump" then
				sequence = selectReloadSequence(client)
			end
		end

		gesture = {
			weapon = weapon,
			startTime = startTime,
			endTime = endTime,
			sequence = sequence,
			frames = frames,
			fade = stage == "close",
		}
		client.cotzReloadGesture = gesture
	end

	if gesture.sequence < 0 then return end

	-- The player gesture API takes a start cycle. Sample it only while a reload stage is active.
	local progress = math.Clamp((now - startTime) / (endTime - startTime), 0, 1)
	local frames = gesture.frames
	local cycle = frames and Lerp(progress, frames[1], frames[2]) / SHOTGUN_LAST_FRAME or progress
	client:AddVCDSequenceToGestureSlot(RELOAD_GESTURE_SLOT, gesture.sequence, cycle, true)
	if frames then
		client:SetLayerPlaybackRate(RELOAD_GESTURE_SLOT, 0)
		if gesture.fade then
			client:AnimSetGestureWeight(RELOAD_GESTURE_SLOT, 1 - progress)
		end
	end
end

hook.Add("UpdateAnimation", "cotz/cw/reload-gesture", updateReloadGesture)

local function CW20_RenderScreenspaceEffects()
	local ply = LocalPlayer()

	-- apply the smoke screen when in a smoke grenade area
	if ply.CW_SmokeScreenIntensity then
		surface.SetDrawColor(100, 100, 100, 255 * ply.CW_SmokeScreenIntensity)
		surface.DrawRect(-1, -1, ScrW() + 2, ScrH() + 2)
	end

	-- reset it, no loops or any other dumb shit required this way
	ply.CW_SmokeScreenIntensity = nil

	local curTime = CurTime()
	local frameTime = FrameTime()

	if curTime > ply.cwFlashbangDuration then
		ply.cwFlashbangIntensity = math.Approach(ply.cwFlashbangIntensity, 0, frameTime)
	end

	ply.cwFlashbangDisplayIntensity = math.Approach(ply.cwFlashbangDisplayIntensity, ply.cwFlashbangIntensity, frameTime * 15)

	if curTime > ply.cwFlashDuration then
		ply.cwFlashIntensity = math.Approach(ply.cwFlashIntensity, 0, frameTime)
	end

	if ply.cwFlashbangDisplayIntensity > 0 then
		DrawMotionBlur(0.01 * (1 - ply.cwFlashbangDisplayIntensity), ply.cwFlashbangDisplayIntensity, 0)

		surface.SetDrawColor(255, 255, 255, 255 * ply.cwFlashIntensity * ply.cwFlashbangDisplayIntensity)
		surface.DrawRect(-1, -1, ScrW() + 2, ScrH() + 2)
	end
end

hook.Add("RenderScreenspaceEffects", "CW20_RenderScreenspaceEffects", CW20_RenderScreenspaceEffects)

-- gotta do the sound logic for the client in a different hook, since the Think hook on the weapon acts really fucking weird and is disabled for like a second on the second weapon deploy :/
local function CW20_Think()
	local ply = LocalPlayer()

	if ply:Alive() then
		local wep = ply:GetActiveWeapon()

		if IsValid(wep) and wep.CW20Weapon then
			if wep.CurSoundTable then
				local t = wep.CurSoundTable[wep.CurSoundEntry]
				local CT = UnPredictedCurTime()

				if CT >= wep.SoundTime + t.time / wep.SoundSpeed then
					if t.sound and t.sound ~= "" then
						wep:EmitSound(t.sound, 70, 100)
					end

					if t.callback then
						t.callback(wep)
					end

					if wep.CurSoundTable[wep.CurSoundEntry + 1] then
						wep.CurSoundEntry = wep.CurSoundEntry + 1
					else
						wep.CurSoundTable = nil
						wep.CurSoundEntry = nil
						wep.SoundTime = nil
					end
				end
			end
		end
	end
end

hook.Add("Think", "CW20_Think", CW20_Think)

local function CW20_Grenade_InitPostEntity()
	local ply = LocalPlayer()
	ply.cwFlashbangDuration = 0
	ply.cwFlashbangIntensity = 0
	ply.cwFlashbangDisplayIntensity = 0
	ply.cwFlashDuration = 0
	ply.cwFlashIntensity = 0
end

hook.Add("InitPostEntity", "CW20_Grenade_InitPostEntity", CW20_Grenade_InitPostEntity)
