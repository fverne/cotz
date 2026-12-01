-- Paranoia: mutants that exist only on this client. They are bare client models, so they cannot damage,
-- block or be hit by anything, and nobody else can see them. Each one chases the local player, makes one
-- attack and vaporizes.
local PLUGIN = PLUGIN

local PSY_THRESHOLD = 60

-- Seconds between spawns, from just under the threshold down to zero PsyHealth.
local INTERVAL_MILD = 45
local INTERVAL_SEVERE = 12
local INTERVAL_JITTER = 0.25
local FIRST_DELAY_MIN, FIRST_DELAY_MAX = 4, 10
local RETRY_DELAY = 3

-- Most hallucinations at once: the first entry whose PsyHealth floor is met.
local LIMITS = {
	{psy = 40, count = 1},
	{psy = 20, count = 2},
	{psy = -math.huge, count = 3},
}

local SPAWN_ATTEMPTS = 16
local SPAWN_MIN_DISTANCE, SPAWN_MAX_DISTANCE = 300, 800
-- Degrees from the view direction, so they do not appear in the middle of the screen.
local SPAWN_MIN_VIEW_ANGLE = 65

local CHASE_SPEED = 320
local MAX_CHASE_SECONDS = 10
local STUCK_SECONDS = 0.8
local CHASE_SOUND_MIN, CHASE_SOUND_MAX = 1.5, 3
local TURN_RATE = 540

local STEP_HEIGHT = 24
local FALL_SPEED = 600
local GROUND_PROBE = 256
local HULL_MINS = Vector(-12, -12, 0)
local HULL_MAXS = Vector(12, 12, 32)
local CHEST_OFFSET = Vector(0, 0, 40)

local REACH = 80
local HIT_GRACE = 25
local HIT_HEIGHT = 72

local VANISH_SECONDS = 0.45
local VANISH_PARTICLES = 24
local VANISH_SOUND = "ambient/levels/citadel/weapon_disintegrate2.wav"
local HIT_SOUND = "Stalker.Claw.Hit"
local MISS_SOUND = "Stalker.Claw.Miss"

local RENDER_MINS = Vector(-192, -192, -64)
local RENDER_MAXS = Vector(192, 192, 192)

-- Event controller location tag prefix for each map.
local MAP_TAG_PREFIXES = {
	rp_marsh_cs = "swamps",
	rp_garbage_cotz = "garbage",
	rp_waystation = "waystation",
	rp_pripyat_remaster = "pripyat",
}

-- Kept on the plugin table so a Lua refresh does not orphan client models.
PLUGIN.hallucinations = PLUGIN.hallucinations or {}

local function IgnoreCharacters(entity)
	return not entity:IsPlayer() and not entity:IsNPC() and not entity:IsNextBot()
end

local function TraceHull(start, endPos)
	return util.TraceHull({
		start = start,
		endpos = endPos,
		mins = HULL_MINS,
		maxs = HULL_MAXS,
		mask = MASK_SOLID,
		filter = IgnoreCharacters,
	})
end

local function CanSee(from, to)
	return not util.TraceLine({start = from, endpos = to, mask = MASK_SOLID, filter = IgnoreCharacters}).Hit
end

local function PlayRandomSound(entity, sounds)
	if not sounds then return end

	entity:EmitSound(sounds.prefix .. math.random(sounds.count))
end

local function TagsInclude(tags, prefix)
	for _, tag in ipairs(tags or {}) do
		if isstring(tag) and string.StartWith(tag, prefix) then return true end
	end

	return false
end

-- Mutant classes the event controller naturally spawns on this map. Unlisted maps have none.
function PLUGIN:GetHallucinationPool()
	if self.hallucinationPool then return self.hallucinationPool end

	local eventController = ix.plugin.list.eventcontroller
	local prefix = MAP_TAG_PREFIXES[game.GetMap()]
	if not eventController or not prefix then return {} end

	local found = {}
	local pool = {}
	for _, event in pairs(eventController.eventdefs) do
		if not TagsInclude(event.difficulty, prefix .. "_") then continue end

		for _, entry in ipairs(event.entities or {}) do
			local class = entry[1]
			if self.hallucinationDefs[class] and not found[class] then
				found[class] = true
				pool[#pool + 1] = class
			end
		end
	end

	self.hallucinationPool = pool

	return pool
end

local function FindSpawnPosition(client)
	local origin = client:GetPos()
	local viewYaw = client:EyeAngles().y

	for _ = 1, SPAWN_ATTEMPTS do
		local side = math.random(2) == 1 and 1 or -1
		local yaw = viewYaw + side * math.Rand(SPAWN_MIN_VIEW_ANGLE, 180)
		local distance = math.Rand(SPAWN_MIN_DISTANCE, SPAWN_MAX_DISTANCE)
		local candidate = origin + Angle(0, yaw, 0):Forward() * distance

		local floor = TraceHull(candidate + Vector(0, 0, 96), candidate - Vector(0, 0, GROUND_PROBE))
		if floor.StartSolid or not floor.Hit or floor.HitSky or floor.HitNormal.z < 0.7 then continue end

		-- A clear line to the player means it can run straight in; it has no pathfinding.
		if not CanSee(floor.HitPos + CHEST_OFFSET, client:EyePos()) then continue end

		return floor.HitPos
	end
end

local function SetSequence(hallucination, name)
	local model = hallucination.model
	local sequence = model:LookupSequence(name)
	if sequence < 0 then sequence = 0 end

	model:ResetSequence(sequence)
	model:SetCycle(0)
	-- The cycle is advanced by hand in Animate.
	model:SetPlaybackRate(0)

	hallucination.sequenceDuration = math.max(model:SequenceDuration(sequence), 0.1)

	return sequence
end

local function Animate(hallucination, delta, loop)
	local cycle = hallucination.cycle + delta * hallucination.playbackRate / hallucination.sequenceDuration
	hallucination.cycle = loop and cycle % 1 or math.min(cycle, 1)
	hallucination.model:SetCycle(hallucination.cycle)
end

function PLUGIN:SpawnHallucination(client)
	local pool = self:GetHallucinationPool()
	if #pool == 0 then return false end

	local definition = self.hallucinationDefs[pool[math.random(#pool)]]
	if not util.IsValidModel(definition.model) then return false end

	local position = FindSpawnPosition(client)
	if not position then return false end

	local model = ClientsideModel(definition.model, RENDERGROUP_TRANSLUCENT)
	if not IsValid(model) then return false end

	local yaw = (client:GetPos() - position):Angle().y
	model:SetPos(position)
	model:SetAngles(Angle(0, yaw, 0))
	model:SetSkin(definition.skin or 0)
	model:SetModelScale(definition.scale or 1)
	model:SetRenderMode(RENDERMODE_TRANSCOLOR)
	-- Attack animations reach well outside the idle bounds.
	model:SetRenderBounds(RENDER_MINS, RENDER_MAXS)
	-- Run sequences with blend grids need to be told they are moving forward.
	model:SetPoseParameter("move_x", 1)
	model:SetPoseParameter("move_y", 0)
	model:SetPoseParameter("move_yaw", 0)

	local hallucination = {
		model = model,
		definition = definition,
		position = position,
		yaw = yaw,
		speed = definition.speed or CHASE_SPEED,
		state = "chase",
		cycle = 0,
		stuckTime = 0,
		chaseUntil = CurTime() + MAX_CHASE_SECONDS,
		nextSound = CurTime(),
	}

	local sequence = SetSequence(hallucination, definition.run)
	local groundSpeed = model:GetSequenceGroundSpeed(sequence)
	hallucination.playbackRate = groundSpeed > 0 and math.Clamp(hallucination.speed / groundSpeed, 0.8, 2.5) or 1

	self.hallucinations[#self.hallucinations + 1] = hallucination

	return true
end

local function StartAttack(hallucination)
	local definition = hallucination.definition
	local attack = definition.attacks[math.random(#definition.attacks)]

	SetSequence(hallucination, attack[1])
	hallucination.state = "attack"
	hallucination.cycle = 0
	hallucination.playbackRate = 1
	hallucination.hitAt = CurTime() + attack[2]

	PlayRandomSound(hallucination.model, definition.attackSound)
end

-- Purely cosmetic: a landed blow is only heard and never reaches the server.
local function ResolveAttack(hallucination, client)
	local offset = client:GetPos() - hallucination.position
	local reach = (hallucination.definition.reach or REACH) + HIT_GRACE
	local landed = offset:Length2DSqr() <= reach * reach and math.abs(offset.z) <= HIT_HEIGHT
		and CanSee(hallucination.position + CHEST_OFFSET, client:EyePos())

	-- Played in the world so removing the model cannot cut it off.
	sound.Play(landed and HIT_SOUND or MISS_SOUND, hallucination.position + CHEST_OFFSET)
end

local function EmitVanishSmoke(position, height)
	local emitter = ParticleEmitter(position)
	if not emitter then return end

	for _ = 1, VANISH_PARTICLES do
		local offset = Vector(math.Rand(-24, 24), math.Rand(-24, 24), math.Rand(0, height))
		local particle = emitter:Add("particle/smokesprites_000" .. math.random(9), position + offset)
		if not particle then continue end

		local shade = math.random(10, 45)
		particle:SetVelocity(VectorRand() * 30 + Vector(0, 0, math.Rand(20, 70)))
		particle:SetDieTime(math.Rand(0.5, 1.1))
		particle:SetStartAlpha(200)
		particle:SetEndAlpha(0)
		particle:SetStartSize(math.Rand(8, 16))
		particle:SetEndSize(math.Rand(28, 44))
		particle:SetRoll(math.Rand(0, 360))
		particle:SetColor(shade, shade, shade + 15)
		particle:SetAirResistance(60)
	end

	emitter:Finish()
end

local function StartVanish(hallucination)
	hallucination.state = "vanish"
	hallucination.vanishStarted = CurTime()

	local _, maxs = hallucination.model:GetModelBounds()
	EmitVanishSmoke(hallucination.position, math.Clamp(maxs.z * hallucination.model:GetModelScale(), 24, 96))
	sound.Play(VANISH_SOUND, hallucination.position + CHEST_OFFSET, 65, math.random(130, 160), 0.35)
end

-- Straight pursuit with wall sliding. Returns false when it made no headway.
local function Move(hallucination, direction, distance, delta)
	local lift = Vector(0, 0, STEP_HEIGHT)
	local start = hallucination.position + lift
	local trace = TraceHull(start, start + direction * distance)

	if not trace.StartSolid and trace.Hit then
		local slide = direction - trace.HitNormal * direction:Dot(trace.HitNormal)
		slide.z = 0
		local slideStart = trace.HitPos + trace.HitNormal
		trace = TraceHull(slideStart, slideStart + slide * distance * (1 - trace.Fraction))
	end

	if trace.StartSolid then return false end

	local position = Vector(trace.HitPos.x, trace.HitPos.y, hallucination.position.z)
	local floor = TraceHull(position + lift, position - Vector(0, 0, GROUND_PROBE))
	if floor.Hit and not floor.StartSolid then
		position.z = math.max(floor.HitPos.z, position.z - FALL_SPEED * delta)
	end

	local movedSqr = (position - hallucination.position):Length2DSqr()
	hallucination.position = position

	return movedSqr >= (distance * 0.25) ^ 2
end

local function FaceTowards(hallucination, offset, delta)
	hallucination.yaw = math.ApproachAngle(hallucination.yaw, offset:Angle().y, TURN_RATE * delta)
	hallucination.model:SetAngles(Angle(0, hallucination.yaw, 0))
end

local function UpdateChase(hallucination, client, delta)
	local offset = client:GetPos() - hallucination.position
	local reach = hallucination.definition.reach or REACH
	local flatDistance = offset:Length2D()

	if flatDistance <= reach and math.abs(offset.z) <= HIT_HEIGHT then
		StartAttack(hallucination)

		return
	end

	-- One that cannot catch up swipes at the air, so every chase still ends in an attack.
	if CurTime() >= hallucination.chaseUntil or hallucination.stuckTime >= STUCK_SECONDS then
		StartAttack(hallucination)

		return
	end

	local direction = Vector(offset.x, offset.y, 0):GetNormalized()
	local distance = math.min(hallucination.speed * delta, flatDistance)
	if Move(hallucination, direction, distance, delta) then
		hallucination.stuckTime = 0
	else
		hallucination.stuckTime = hallucination.stuckTime + delta
	end

	hallucination.model:SetPos(hallucination.position)
	FaceTowards(hallucination, offset, delta)
	Animate(hallucination, delta, true)

	if CurTime() < hallucination.nextSound then return end

	hallucination.nextSound = CurTime() + math.Rand(CHASE_SOUND_MIN, CHASE_SOUND_MAX)
	PlayRandomSound(hallucination.model, hallucination.definition.chaseSound)
end

local function UpdateAttack(hallucination, client, delta)
	FaceTowards(hallucination, client:GetPos() - hallucination.position, delta)
	Animate(hallucination, delta, false)

	if CurTime() < hallucination.hitAt then return end

	ResolveAttack(hallucination, client)
	StartVanish(hallucination)
end

-- Returns true once the hallucination should be removed.
local function UpdateVanish(hallucination)
	local fraction = (CurTime() - hallucination.vanishStarted) / VANISH_SECONDS
	if fraction >= 1 then return true end

	hallucination.model:SetColor(Color(255, 255, 255, 255 * (1 - fraction)))

	return false
end

function PLUGIN:RemoveHallucinations()
	for _, hallucination in ipairs(self.hallucinations) do
		if IsValid(hallucination.model) then
			hallucination.model:Remove()
		end
	end

	self.hallucinations = {}
	self.nextHallucination = nil
end

local function UpdateHallucinations(plugin, client, delta)
	for index = #plugin.hallucinations, 1, -1 do
		local hallucination = plugin.hallucinations[index]
		local finished = not IsValid(hallucination.model)

		if not finished then
			if hallucination.state == "chase" then
				UpdateChase(hallucination, client, delta)
			elseif hallucination.state == "attack" then
				UpdateAttack(hallucination, client, delta)
			else
				finished = UpdateVanish(hallucination)
			end
		end

		if finished then
			if IsValid(hallucination.model) then hallucination.model:Remove() end
			table.remove(plugin.hallucinations, index)
		end
	end
end

local function GetLimit(psy)
	for _, limit in ipairs(LIMITS) do
		if psy >= limit.psy then return limit.count end
	end
end

local function GetInterval(psy)
	local severity = math.Clamp(1 - psy / PSY_THRESHOLD, 0, 1)

	return Lerp(severity, INTERVAL_MILD, INTERVAL_SEVERE) * math.Rand(1 - INTERVAL_JITTER, 1 + INTERVAL_JITTER)
end

local function ScheduleSpawns(plugin, client)
	local psy = client:GetPsyHealth()

	if psy >= PSY_THRESHOLD or client:GetNWBool("ix_psysuppressed") then
		plugin.nextHallucination = nil

		for _, hallucination in ipairs(plugin.hallucinations) do
			if hallucination.state ~= "vanish" and IsValid(hallucination.model) then
				StartVanish(hallucination)
			end
		end

		return
	end

	if not plugin.nextHallucination then
		plugin.nextHallucination = CurTime() + math.Rand(FIRST_DELAY_MIN, FIRST_DELAY_MAX)

		return
	end

	if CurTime() < plugin.nextHallucination or #plugin.hallucinations >= GetLimit(psy) then return end
	-- Observers and passengers get none.
	if client:GetMoveType() == MOVETYPE_NOCLIP or client:InVehicle() then return end

	local spawned = plugin:SpawnHallucination(client)
	plugin.nextHallucination = CurTime() + (spawned and GetInterval(psy) or RETRY_DELAY)
end

function PLUGIN:Think()
	local client = LocalPlayer()
	if not IsValid(client) then return end

	local character = client:GetCharacter()
	local inMenu = IsValid(ix.gui.characterMenu) and ix.gui.characterMenu:IsVisible()
	if not character or not client:Alive() or inMenu or character ~= self.hallucinationCharacter then
		if #self.hallucinations > 0 or self.nextHallucination then self:RemoveHallucinations() end
		self.hallucinationCharacter = character

		return
	end

	ScheduleSpawns(self, client)

	if #self.hallucinations > 0 then
		UpdateHallucinations(self, client, FrameTime())
	end
end
