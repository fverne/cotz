-- Opt-in procedural legs (ENT.ProceduralLegs = {...} in a mutant's shared.lua); see docs/mutant-base.md.
-- Feet stay planted in the world and step in two alternating groups while inverse kinematics bends each leg
-- chain to reach them. It follows the entity's angles, so it works on floors, walls and ceilings.
-- Cost: nothing while the mutant is not drawn, no traces while it stands still, two traces per step while it
-- walks nearby, none farther away, and the authored pose beyond that.
-- Adapted from the "accurate spider [drgbase]" Workshop addon (3835764145).
local TRACE_DISTANCE_SQR = 1500 ^ 2
local ANIMATE_DISTANCE_SQR = 3000 ^ 2
local SOUND_DISTANCE_SQR = 1500 ^ 2
local MAX_FRAME_SECONDS = 0.05
local TELEPORT_SQR = 150 ^ 2
local STILL_SPEED = 8
local VELOCITY_RATE = 6
local HOME_RATE = 22
local TILT_RATE = 7
local BOB_RATE = 12
local MAX_TILT = 15
local MAX_LEAD = 0.18
local LEAD_SECONDS = 0.18
local MAX_STRETCH = 0.96
local FORCE_STEP = 0.8
local GROUP_FOLLOW = 0.4
local IK_PASSES = 6
local IK_TOLERANCE_SQR = 0.5 ^ 2
local STEP_SOUND_COOLDOWN = 0.09
local REACH_BLEND_RATE = 14
local REACH_LUNGE = 14

local DEFAULTS = {
	stepTrigger = 0.22,   -- step once a foot is this far from home, as a fraction of leg reach
	stepHeight = 0.13,    -- peak foot lift, as a fraction of leg reach
	stepSlow = 0.28,      -- seconds per step when barely moving
	stepFast = 0.11,      -- seconds per step at fullSpeed
	fullSpeed = 230,
	bob = 0.03,           -- body drop while feet are airborne, as a fraction of leg reach
	breath = 0.004,
	stepSoundLevel = 70,
	stepVolume = 0.35,
}

local traceResult = {}

local function walkable(entity)
	if entity:IsWorld() then return true end

	return not entity:IsPlayer() and not entity:IsNPC() and not entity:IsNextBot() and not entity:IsRagdoll()
end

local groundTrace = {output = traceResult, filter = walkable, mask = MASK_SOLID}

local function groundBelow(point, up, reach)
	groundTrace.start = point + up * (reach * 0.6)
	groundTrace.endpos = point - up * (reach * 0.8)
	util.TraceLine(groundTrace)
	if traceResult.Hit and not traceResult.StartSolid then return traceResult.HitPos end
end

local function rotateAroundAxis(vector, axis, radians)
	local cosine, sine = math.cos(radians), math.sin(radians)

	return vector * cosine + axis:Cross(vector) * sine + axis * (axis:Dot(vector) * (1 - cosine))
end

-- The axis and angle turning one bone segment onto another, or nil when they already line up.
local function segmentTurn(from, to)
	local axis = from:Cross(to)
	local sine = axis:Length()
	if sine < 1e-5 then return end
	axis:Div(sine)

	return axis, math.atan2(sine, from:Dot(to))
end

-- FABRIK on preallocated joints: drags the tip to the target while keeping every segment's length.
local function solveChain(joints, lengths, total, target)
	local count = #joints
	local root = joints[1]
	local rootX, rootY, rootZ = root.x, root.y, root.z
	local distance = root:Distance(target)
	if distance < 1e-3 then return end
	if distance >= total * 0.999 then
		local x, y, z = (target.x - rootX) / distance, (target.y - rootY) / distance, (target.z - rootZ) / distance
		for index = 2, count do
			local previous, length = joints[index - 1], lengths[index - 1]
			joints[index]:SetUnpacked(previous.x + x * length, previous.y + y * length, previous.z + z * length)
		end

		return
	end

	local function constrain(joint, anchor, length)
		joint:Sub(anchor)
		local current = joint:Length()
		if current < 1e-4 then
			joint:SetUnpacked(0, 0, 1)
			current = 1
		end
		joint:Mul(length / current)
		joint:Add(anchor)
	end

	for _ = 1, IK_PASSES do
		joints[count]:Set(target)
		for index = count - 1, 1, -1 do
			constrain(joints[index], joints[index + 1], lengths[index])
		end
		root:SetUnpacked(rootX, rootY, rootZ)
		for index = 2, count do
			constrain(joints[index], joints[index - 1], lengths[index - 1])
		end
		if joints[count]:DistToSqr(target) <= IK_TOLERANCE_SQR then return end
	end
end

-- Reads the leg chains from the authored pose.
local function captureLegs(actor, config)
	local legs, reachSum = {}, 0
	for _, chain in ipairs(config.chains) do
		local leg = {bones = {}, joints = {}, rest = {}, lengths = {}, matrices = {}, reach = 0}
		for index, name in ipairs(chain.bones) do
			local bone = actor:LookupBone(name)
			local matrix = bone and actor:GetBoneMatrix(bone)
			if not matrix then
				ErrorNoHalt(string.format("[COTZ procedural legs] %s: missing bone %s\n", actor:GetClass(), name))
				return
			end
			leg.bones[index] = bone
			leg.joints[index], leg.rest[index] = Vector(), Vector()
			local localPosition = actor:WorldToLocal(matrix:GetTranslation())
			if index > 1 then
				leg.lengths[index - 1] = localPosition:Distance(leg.homeLocal)
				leg.reach = leg.reach + leg.lengths[index - 1]
			end
			leg.homeLocal = localPosition
		end
		leg.branch = chain.branch and actor:LookupBone(chain.branch)
		leg.side = leg.homeLocal.y >= 0 and 1 or -1
		reachSum = reachSum + leg.reach
		legs[#legs + 1] = leg
	end

	-- Two groups alternate: neighbours on a side, and the pair across from each other, never lift together.
	for _, side in ipairs({1, -1}) do
		local sideLegs = {}
		for _, leg in ipairs(legs) do
			if leg.side == side then sideLegs[#sideLegs + 1] = leg end
		end
		table.sort(sideLegs, function(a, b) return a.homeLocal.x > b.homeLocal.x end)
		for index, leg in ipairs(sideLegs) do
			leg.group = (index + (side == 1 and 0 or 1)) % 2 + 1
		end
		if sideLegs[1] then sideLegs[1].front = true end
	end

	return legs, reachSum / #legs
end

local function resetFeet(state)
	for _, leg in ipairs(state.legs) do
		leg.foot, leg.step = nil, nil
	end
	state.velocity, state.lastPosition = Vector(), nil
end

local function stepSound(actor, config, state, position, speedFraction, now)
	local sounds = config.stepSounds
	if not sounds or now < state.nextSound or EyePos():DistToSqr(position) > SOUND_DISTANCE_SQR then return end
	state.nextSound = now + STEP_SOUND_COOLDOWN
	sound.Play(sounds[math.random(#sounds)], position, config.stepSoundLevel, math.random(85, 105),
		config.stepVolume * (0.55 + 0.45 * speedFraction))
end

local function footTarget(leg, home, lead, up, traced)
	local target = home + lead
	if traced then target = groundBelow(target, up, leg.reach) or target end
	local offset = target - leg.rootWorld
	local limit = leg.reach * MAX_STRETCH
	if offset:LengthSqr() > limit ^ 2 then target = leg.rootWorld + offset:GetNormalized() * limit end

	return target
end

local function startStep(leg, duration, home, lead, up, traced)
	leg.step = {progress = 0, duration = duration, from = leg.foot, to = footTarget(leg, home, lead, up, traced)}
end

-- Plants and moves the feet. Runs at most once per frame, and only while the bones are being set up.
local function updateFeet(actor, config, state, traced, elapsed, now)
	local position, forward, up = actor:GetPos(), actor:GetForward(), actor:GetUp()
	if state.lastPosition then
		if position:DistToSqr(state.lastPosition) > TELEPORT_SQR then
			resetFeet(state)
		else
			local velocity = (position - state.lastPosition) / elapsed
			velocity = velocity - up * velocity:Dot(up)
			state.velocity = LerpVector(1 - math.exp(-VELOCITY_RATE * elapsed), state.velocity, velocity)
		end
	end
	state.lastPosition = position

	local speed = state.velocity:Length()
	local speedFraction = math.Clamp(speed / config.fullSpeed, 0, 1)
	local duration = Lerp(speedFraction, config.stepSlow, config.stepFast)
	local trigger = state.reach * config.stepTrigger * (speed < STILL_SPEED and 0.8 or 1)
	local lead = state.velocity * LEAD_SECONDS
	local maxLead = state.reach * MAX_LEAD
	if lead:LengthSqr() > maxLead ^ 2 then lead = lead:GetNormalized() * maxLead end

	local homeBlend = 1 - math.exp(-HOME_RATE * elapsed)
	local stepping, wanted = {false, false}, {0, 0}
	local airborne = 0
	for _, leg in ipairs(state.legs) do
		local home = actor:LocalToWorld(leg.homeLocal)
		leg.home = leg.home and LerpVector(homeBlend, leg.home, home) or home
		if not leg.foot then
			leg.foot = traced and groundBelow(leg.home, up, leg.reach) or Vector(leg.home.x, leg.home.y, leg.home.z)
			leg.position = leg.foot
		end

		local step = leg.step
		if step then
			step.progress = step.progress + elapsed / step.duration
			if step.progress >= 1 then
				leg.foot, leg.position, leg.step = step.to, step.to, nil
				stepSound(actor, config, state, leg.foot, speedFraction, now)
			else
				local progress = step.progress
				local eased = progress * progress * (3 - 2 * progress)
				leg.position = LerpVector(eased, step.from, step.to)
					+ up * (math.sin(math.pi * progress ^ 0.7) * leg.reach * config.stepHeight)
				stepping[leg.group] = true
				airborne = airborne + 1
			end
		else
			leg.position = leg.foot
			-- Distance along the surface only: a planted foot's height may differ from the flat home height.
			local offset = leg.foot - leg.home
			local height = offset:Dot(up)
			local stray = math.sqrt(math.max(0, offset:LengthSqr() - height ^ 2))
			if math.abs(height) > leg.reach * 0.5 then stray = stray + math.abs(height) end
			leg.stray = stray
			wanted[leg.group] = math.max(wanted[leg.group], stray)
		end
	end

	local first = wanted[1] >= wanted[2] and 1 or 2
	for pass = 1, 2 do
		local group = pass == 1 and first or 3 - first
		if wanted[group] > trigger and not stepping[3 - group] then
			for _, leg in ipairs(state.legs) do
				if leg.group == group and not leg.step and leg.stray > trigger * GROUP_FOLLOW then
					startStep(leg, duration, leg.home, lead, up, traced)
				end
			end
			stepping[group] = true
		end
	end
	-- A sharp turn or a new surface can leave a foot far behind; it steps without waiting for its group.
	for _, leg in ipairs(state.legs) do
		if not leg.step and (leg.stray or 0) > leg.reach * FORCE_STEP then
			startStep(leg, duration, leg.home, lead, up, traced)
		end
	end

	-- Lean the body to match the footing.
	local count = #state.legs
	local meanX, meanY, meanZ = 0, 0, 0
	for _, leg in ipairs(state.legs) do
		local offset = leg.position - position
		leg.localX, leg.localY, leg.localZ = offset:Dot(forward), -offset:Dot(actor:GetRight()), offset:Dot(up)
		meanX, meanY, meanZ = meanX + leg.localX, meanY + leg.localY, meanZ + leg.localZ
	end
	meanX, meanY, meanZ = meanX / count, meanY / count, meanZ / count
	local xx, xz, yy, yz = 0, 0, 0, 0
	for _, leg in ipairs(state.legs) do
		local x, y, z = leg.localX - meanX, leg.localY - meanY, leg.localZ - meanZ
		xx, xz, yy, yz = xx + x * x, xz + x * z, yy + y * y, yz + y * z
	end
	local pitch = xx > 1 and math.Clamp(-math.deg(math.atan(xz / xx)), -MAX_TILT, MAX_TILT) or 0
	local roll = yy > 1 and math.Clamp(math.deg(math.atan(yz / yy)), -MAX_TILT, MAX_TILT) or 0
	local tiltBlend = 1 - math.exp(-TILT_RATE * elapsed)
	state.pitch, state.roll = Lerp(tiltBlend, state.pitch, pitch), Lerp(tiltBlend, state.roll, roll)

	local bob = -state.reach * config.bob * (airborne / count)
		+ math.sin(now * 2.2 + actor:EntIndex()) * state.reach * config.breath
	state.bob = Lerp(1 - math.exp(-BOB_RATE * elapsed), state.bob, bob)
end

-- While rearing for an attack, the front pair lifts towards the mouth.
local function reachPose(actor, config, state, leg, now)
	if state.reaching <= 0.01 or not config.reachOffset then return leg.position end

	local offset = config.reachOffset
	local wave = math.sin(now * 18 + (leg.side == 1 and 0 or math.pi))
	local target = actor:LocalToWorld(Vector(offset.x + wave * 4, leg.side * offset.y, offset.z + wave * 3))
	local stretch = target - leg.rootWorld
	local limit = leg.reach * MAX_STRETCH
	if stretch:LengthSqr() > limit ^ 2 then target = leg.rootWorld + stretch:GetNormalized() * limit end

	return LerpVector(state.reaching, leg.position, target)
end

local function applyLeg(actor, leg, target)
	local count = #leg.bones
	for index = 1, count do
		local matrix = leg.matrices[index]
		local translation = matrix:GetTranslation()
		leg.rest[index]:Set(translation)
		leg.joints[index]:Set(translation)
	end
	solveChain(leg.joints, leg.lengths, leg.reach, target)

	local axis, radians
	for index = 1, count do
		local matrix = leg.matrices[index]
		-- The tip has no segment of its own, so it keeps the last segment's turn.
		if index < count then
			axis, radians = segmentTurn(leg.rest[index + 1] - leg.rest[index],
				leg.joints[index + 1] - leg.joints[index])
		end
		local angles = matrix:GetAngles()
		if axis then angles:RotateAroundAxis(axis, math.deg(radians)) end
		matrix:SetTranslation(leg.joints[index])
		matrix:SetAngles(angles)
		actor:SetBoneMatrix(leg.bones[index], matrix)

		-- A side bone hanging off the hip turns with the first segment.
		if index == 1 and leg.branch and axis then
			local branch = actor:GetBoneMatrix(leg.branch)
			if branch then
				local offset = branch:GetTranslation() - leg.rest[1]
				branch:SetTranslation(leg.joints[1] + rotateAroundAxis(offset, axis, radians))
				local branchAngles = branch:GetAngles()
				branchAngles:RotateAroundAxis(axis, math.deg(radians))
				branch:SetAngles(branchAngles)
				actor:SetBoneMatrix(leg.branch, branch)
			end
		end
	end
end

local function buildBones(actor)
	local state = actor.cotzLegs
	if not state or state.failed then return end
	local config = actor.cotzLegConfig
	if not state.legs then
		-- The first setup sees the authored pose, before anything has moved a bone.
		state.legs, state.reach = captureLegs(actor, config)
		if not state.legs then
			state.failed = true
			return
		end
		resetFeet(state)
	end

	local distanceSqr = EyePos():DistToSqr(actor:GetPos())
	if distanceSqr > ANIMATE_DISTANCE_SQR then
		state.animating = false
		return
	end

	-- Matrices are fresh on every bone setup, so read them all before moving any leg.
	for _, leg in ipairs(state.legs) do
		for index, bone in ipairs(leg.bones) do
			leg.matrices[index] = actor:GetBoneMatrix(bone)
			if not leg.matrices[index] then return end
		end
		leg.rootWorld = leg.matrices[1]:GetTranslation()
	end

	local frame, now = FrameNumber(), CurTime()
	if state.frame ~= frame then
		state.frame = frame
		-- After a gap off screen or far away, the old footing is meaningless.
		if not state.animating or now - state.updated > 0.25 then resetFeet(state) end
		local elapsed = math.Clamp(now - state.updated, 0.001, MAX_FRAME_SECONDS)
		state.updated, state.animating = now, true
		updateFeet(actor, config, state, distanceSqr <= TRACE_DISTANCE_SQR, elapsed, now)
	end

	for _, leg in ipairs(state.legs) do
		if leg.position then
			applyLeg(actor, leg, leg.front and reachPose(actor, config, state, leg, now) or leg.position)
		end
	end
end

function ENT:STALKERNPCInitProceduralLegs()
	local config = table.Copy(self.ProceduralLegs)
	for key, value in pairs(DEFAULTS) do
		if config[key] == nil then config[key] = value end
	end
	self.cotzLegConfig = config
	self.cotzLegs = {pitch = 0, roll = 0, bob = 0, reaching = 0, updated = 0, nextSound = 0}
	if self.cotzLegCallback then self:RemoveCallback("BuildBonePositions", self.cotzLegCallback) end
	self.cotzLegCallback = self:AddCallback("BuildBonePositions", buildBones)
end

-- Body motion goes through the render origin and angles, so only leg bones are ever rewritten.
function ENT:STALKERNPCThinkProceduralLegs()
	local state = self.cotzLegs
	if not state or not state.legs then return end

	-- Legs reach far outside the collision bounds, which the engine also resets when they change.
	local size = state.reach * 1.5
	self:SetRenderBounds(Vector(-size, -size, -size), Vector(size, size, size))

	local now = CurTime()
	local attacking = self:GetNW2Float("cotzLegReachUntil", 0) > now
	state.reaching = Lerp(1 - math.exp(-REACH_BLEND_RATE * FrameTime()), state.reaching, attacking and 1 or 0)
	if not state.animating or now - state.updated > 0.25 then
		self:SetRenderOrigin()
		self:SetRenderAngles()
		return
	end

	local angles = self:GetAngles()
	local up, right, forward = angles:Up(), angles:Right(), angles:Forward()
	local origin = self:GetPos() + up * state.bob + forward * (REACH_LUNGE * state.reaching)
	angles:RotateAroundAxis(right, -state.pitch)
	angles:RotateAroundAxis(forward, state.roll)
	self:SetRenderOrigin(origin)
	self:SetRenderAngles(angles)
end
