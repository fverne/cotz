-- Mutant footsteps ported from GAMMA. A class opts in with ENT.FootstepProfile. The generated profile table
-- holds each profile's step material and, per animation, the X-Ray step_params timing: the loop is split into
-- `cycles` strides and every foot lands at its time within a stride. Sequences without timing step by distance
-- travelled instead, and sequences whose model events already play footsteps are left to those events.
-- Each client plays the steps from the networked sequence and cycle, so they cost no network traffic.
local FOOTSTEPS = include("cl_footstep_profiles.lua")

local HEARING_DISTANCE_SQR = 2500 * 2500
local GROUND_LIFT = Vector(0, 0, 8)
local GROUND_REACH = Vector(0, 0, -40)
local WATER_PROBE = Vector(0, 0, 6)
local PITCH_MIN = 95
local PITCH_MAX = 105
-- Larger jumps between client thinks are teleports or PVS re-entry, not walking.
local MAX_STEP_TRAVEL = 128

local function isGrounded(actor, position)
	local trace = util.TraceLine({
		start = position + GROUND_LIFT,
		endpos = position + GROUND_REACH,
		filter = actor,
		mask = MASK_SOLID_BRUSHONLY,
	})

	return trace.Hit
end

local function playStep(actor, profile, volume)
	local position = actor:GetPos()
	if not isGrounded(actor, position) then return end

	local inWater = bit.band(util.PointContents(position + WATER_PROBE), CONTENTS_WATER) ~= 0
	local material = FOOTSTEPS.materials[inWater and "water" or profile.material]
	if not material then return end

	local sounds = material.sounds
	sound.Play(sounds[math.random(#sounds)], position, material.level, math.random(PITCH_MIN, PITCH_MAX), volume)
end

local function playTimedSteps(actor, profile, timing)
	local phase = actor:GetCycle() * timing.cycles
	local last = actor.cotzStepPhase
	actor.cotzStepPhase = phase
	if not last then return end

	if phase < last then phase = phase + timing.cycles end
	if phase - last > timing.cycles then return end

	for stride = math.floor(last), math.floor(phase) do
		for _, step in ipairs(timing.steps) do
			local landing = stride + step[1]
			if landing > last and landing <= phase then playStep(actor, profile, step[2]) end
		end
	end
end

local function playStrideSteps(actor, profile, travelled)
	if travelled > MAX_STEP_TRAVEL then
		actor.cotzStepTravel = 0
		return
	end

	local total = (actor.cotzStepTravel or 0) + travelled
	if total >= profile.stride then
		total = total - profile.stride
		playStep(actor, profile, 1)
	end

	actor.cotzStepTravel = total
end

local function horizontalTravel(actor)
	local position = actor:GetPos()
	local last = actor.cotzStepPosition
	actor.cotzStepPosition = position
	if not last then return 0 end

	local dx, dy = position.x - last.x, position.y - last.y

	return math.sqrt(dx * dx + dy * dy)
end

local function resetSequence(actor, profile, sequence)
	local name = actor:GetSequenceName(sequence)
	actor.cotzStepSequence = sequence
	actor.cotzStepTiming = profile.sequences[name]
	actor.cotzStepByEvents = profile.eventSequences[name] == true
	actor.cotzStepPhase = nil
end

function ENT:STALKERNPCThinkFootsteps()
	local profile = FOOTSTEPS.profiles[self.FootstepProfile]
	if not profile then return end

	-- Entities can think before the local player exists while joining.
	local viewer = LocalPlayer()
	if not IsValid(viewer) then return end

	if self:GetPos():DistToSqr(viewer:GetPos()) > HEARING_DISTANCE_SQR then
		self.cotzStepPosition = nil
		self.cotzStepPhase = nil
		return
	end

	local sequence = self:GetSequence()
	if sequence ~= self.cotzStepSequence then resetSequence(self, profile, sequence) end

	local travelled = horizontalTravel(self)
	if self.cotzStepByEvents then return end

	if self.cotzStepTiming then
		playTimedSteps(self, profile, self.cotzStepTiming)
		return
	end

	playStrideSteps(self, profile, travelled)
end
