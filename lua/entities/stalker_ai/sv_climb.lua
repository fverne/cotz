-- Opt-in wall and ceiling climbing for mutants (ENT.CanClimb = true); see docs/mutant-base.md.
-- Climbing uses collision traces only, so it needs neither a navmesh nor a nodegraph. A climbing mutant runs
-- no engine schedules, and its own angles carry the surface frame (up is the surface normal), so any model
-- turns correctly without client code.
-- Surface following is adapted from the "accurate spider [drgbase]" Workshop addon (3835764145).
local CONSIDER_INTERVAL = 0.5
local ENGAGED_INTERVAL = 0.05
local IDLE_INTERVAL = 0.1
local LURK_INTERVAL = 0.2
local MAX_STEP_SECONDS = 0.15
local ATTACH_SECONDS = 0.35
local ATTACH_RATE = 14
local ATTACH_LIFT = 12
local ENGAGED_TURN_RATE = 8
local IDLE_TURN_RATE = 4
local CORNER_RATE = 14
local SURFACE_RATE = 10
local MAX_SURFACE_BLEND = 0.6
local FLOOR_NORMAL_Z = 0.7
local WALL_NORMAL_Z = 0.35
local CEILING_NORMAL_Z = -0.5
local SAME_SURFACE_DOT = 0.9
local LANDING_RISE = 40
local LOST_GRACE = 0.3
local BURIED_SECONDS = 1.5
local STALL_SECONDS = 4
local STALL_DISTANCE_SQR = 24 ^ 2
local TIMEOUT_GRACE = 15
local NO_ENEMY_SECONDS = 3
local HIGH_TARGET = 64
local LOW_TARGET = 128
local APPROACH_SECONDS = 8
local APPROACH_ARRIVAL_SQR = 48 ^ 2
local APPROACH_STANDOFF = 30
local ATTACH_PROBE_HEIGHT = 20
local SEARCH_RETRY = 2
local RECLIMB_DELAY = 3
local HUNT_INTERVAL = 6
local HUNT_MIN_DISTANCE, HUNT_MAX_DISTANCE = 350, 1400
local HUNT_CEILING_MIN, HUNT_CEILING_MAX = 150, 600
local OBSTACLE_REACH = 70
local OBSTACLE_CLIMB = 200
local IDLE_DIRECTIONS = 6
local EDGE_STEP, EDGE_REACH = 48, 384
local EDGE_DROP = 80
local LEDGE_STEP, LEDGE_REACH = 12, 90
local LEDGE_TOLERANCE = 24
local DROP_RETRY = 4
local DROP_CHECK_INTERVAL = 0.2
local DROP_DOWN_SPEED = 150
local DROP_MAX_SPEED = 600
local DROP_LEAD_SECONDS = 0.3
local DROP_REACH = 72
local WALL_DROP_RANGE, WALL_DROP_HEIGHT = 320, 80
-- Wall searches fan out from the goal's bearing, nearest bearings first.
local SEARCH_BEARINGS = {0, 30, -30, 60, -60, 100, -100}

ENT.CanClimb = false
ENT.ClimbSpeed = 160
ENT.ClimbChaseSpeedScale = 1.4
-- Distance the origin floats off the surface, and the body centre's distance from the origin along its up.
ENT.ClimbSurfaceOffset = 8
ENT.ClimbBodyHeight = 28
ENT.ClimbHullSize = 16
-- How far ahead of the origin the body reaches, and its half width. These keep the model out of corners.
ENT.ClimbFrontReach = 56
ENT.ClimbBodyReach = 44
ENT.ClimbBodyWidth = 16
ENT.ClimbHoldDistance = 56
ENT.ClimbSearchRange = 600
ENT.ClimbMinWallHeight = 100
ENT.ClimbMaxDuration = 60
ENT.ClimbHuntChance = 0.4
ENT.ClimbIdleChance = 0.5
ENT.ClimbIdleInterval = {8, 16}
ENT.ClimbWanderSeconds = {12, 25}
ENT.ClimbCeilingChance = 0.8
ENT.ClimbCeilingSeconds = {20, 45}
ENT.ClimbDropRadius = 140
ENT.ClimbDropMaxHeight = 500
-- Contact damage of a drop from a wall or ceiling; 0 drops without attacking.
ENT.ClimbDropDamage = 0

-- Reused by every climb trace; results are read before the next trace overwrites them.
local lineResult = {}
local hullResult = {}

-- Only the world and static props are climbable. Entities move, break and unfreeze under a climber.
local function worldOnly(entity)
	return entity:IsWorld()
end

local lineTrace = {output = lineResult, mask = MASK_SOLID, filter = worldOnly}
local hullTrace = {output = hullResult, mask = MASK_NPCSOLID}

local function surfaceTrace(start, finish)
	lineTrace.start, lineTrace.endpos = start, finish
	util.TraceLine(lineTrace)

	return lineResult.Hit and not lineResult.HitSky and not lineResult.StartSolid
end

local function onPlane(vector, normal)
	return vector - normal * vector:Dot(normal)
end

local function flat(vector)
	return Vector(vector.x, vector.y, 0)
end

local function randomRange(range)
	return math.Rand(range[1], range[2])
end

local function takeBudget()
	return not ix or not ix.eventController or ix.eventController:TakeSearchBudget()
end

local function blend(rate, elapsed, limit)
	return math.min(limit or 1, 1 - math.exp(-rate * elapsed))
end

local function clampLength(vector, length)
	if vector:LengthSqr() <= length ^ 2 then return vector end

	return vector:GetNormalized() * length
end

local function clearSchedules(actor)
	actor:ClearSchedule()
	if actor.ScheduleFinished then actor:ScheduleFinished() end
	if actor.EngineScheduleFinish then actor:EngineScheduleFinish() end
end

local function clearGroundNavigation(actor)
	actor.cotzUnreachableRecovery, actor.cotzNavigationRetreat, actor.cotzNavigationRecovery = nil, nil, nil
	actor.cotzNavigationIntent, actor.cotzNavigationMotion = nil, nil
	actor.cotzNavigationIntentGrounded = nil
end

function ENT:STALKERNPCInitClimb()
	local mins, maxs = self:GetCollisionBounds()
	self.cotzClimbStandMins, self.cotzClimbStandMaxs = mins, maxs
	self.cotzClimbStandView = self:GetInternalVariable("m_vecViewOffset")
	local now = CurTime()
	-- Spread searches out so a group spawned together does not trace on the same tick.
	self.cotzNextClimbConsider = now + (self:EntIndex() % 10) * 0.05
	self.cotzNextIdleClimb = now + randomRange(self.ClimbIdleInterval)
end

-- True while climbing, or while walking to a surface it chose. The base leaves its schedules alone then.
function ENT:STALKERNPCIsClimbBusy()
	return self.cotzClimbing ~= nil or self.cotzClimbApproach ~= nil
end

function ENT:STALKERNPCCanStandAt(position)
	hullTrace.start, hullTrace.endpos = position, position
	hullTrace.mins, hullTrace.maxs = self.cotzClimbStandMins, self.cotzClimbStandMaxs
	hullTrace.filter = self
	util.TraceHull(hullTrace)
	hullTrace.filter = nil

	return not hullResult.StartSolid and not hullResult.AllSolid
end

-- The collision cube follows the body off the surface. Sight uses the view offset, which the engine never
-- rotates, so it moves there too; otherwise a mutant under a ceiling would look out from inside it.
local function setSurfaceBounds(actor, state)
	local normal = state.normal
	if state.boundsNormal and normal:Dot(state.boundsNormal) > 0.95 then return end

	state.boundsNormal = Vector(normal.x, normal.y, normal.z)
	local center = normal * actor.ClimbBodyHeight
	local half = Vector(actor.ClimbHullSize, actor.ClimbHullSize, actor.ClimbHullSize)
	actor:SetCollisionBounds(center - half, center + half)
	actor:SetSaveValue("m_vecViewOffset", center)
end

local function applyPose(actor, state, position)
	actor:SetPos(position)
	actor:SetAngles(state.dir:AngleEx(state.normal))
	setSurfaceBounds(actor, state)
end

-- options.ascendTo climbs straight up to that height first, options.descend heads down to the floor, and
-- options.idle wanders until it gets bored (options.ceiling makes for the ceiling and lurks there).
function ENT:STALKERNPCStartClimb(normal, point, options)
	if not self.CanClimb or self.cotzClimbing or self.IsAlive == false or self.cotzSleeping
		or self:STALKERNPCNavigationBusy() then return false end

	options = options or {}
	local now = CurTime()
	local position = self:GetPos()
	local heading = Vector(0, 0, options.descend and -1 or 1)
	local direction = onPlane(heading, normal)
	direction:Normalize()
	local attach = Vector(point.x, point.y, options.descend and point.z or position.z + ATTACH_LIFT)
		+ normal * self.ClimbSurfaceOffset
	local overLip = options.descend and Vector(attach.x, attach.y, position.z + ATTACH_LIFT) or nil

	clearGroundNavigation(self)
	self:StopMoving()
	clearSchedules(self)
	self.cotzClimbApproach = nil
	self.cotzClimbing = {
		normal = Vector(normal.x, normal.y, normal.z), dir = direction, attach = attach, overLip = overLip,
		startPosition = position, started = now, lastUpdate = now, nextUpdate = now, side = 1,
		ascendTo = options.ascendTo, descend = options.descend, idle = options.idle,
		ceiling = options.ceiling, lost = 0, buried = 0, stallPosition = position, stallAt = now + STALL_SECONDS,
		moveType = self:GetMoveType(),
	}
	self:SetMoveType(MOVETYPE_NONE)
	self:SetGroundEntity(NULL)
	self:SetLocalVelocity(vector_origin)
	self:STALKERNPCOnClimbStart(self.cotzClimbing)

	return true
end

function ENT:STALKERNPCOnClimbStart()
end

function ENT:STALKERNPCOnClimbEnd()
end

-- A clear place for the upright ground hull near the surface it is leaving.
function ENT:STALKERNPCClimbStandPosition(state, preferred)
	local position = self:GetPos()
	local normal = state.normal
	local radius = self.cotzClimbStandMaxs.x + 4
	local height = self.cotzClimbStandMaxs.z + 4
	local away = flat(normal)
	if away:LengthSqr() > 0 then away:Normalize() end
	local candidates = {
		preferred,
		normal.z >= CEILING_NORMAL_Z and position + away * radius + Vector(0, 0, 2) or nil,
		position - Vector(0, 0, height),
		position + away * radius - Vector(0, 0, height / 2),
		position + normal * radius * 2,
	}
	for index = 1, 5 do
		local candidate = candidates[index]
		if candidate and util.IsInWorld(candidate) and self:STALKERNPCCanStandAt(candidate) then
			return candidate
		end
	end

	-- Where it left the ground was clear, and a persistent world must not keep a mutant stuck in geometry.
	return state.startPosition
end

function ENT:STALKERNPCEndClimb(reason, preferred)
	local state = self.cotzClimbing
	if not state then return end

	local position = self:STALKERNPCClimbStandPosition(state, preferred)
	self.cotzClimbing = nil
	local forward = flat(state.dir)
	if forward:LengthSqr() < 0.01 then forward = flat(state.normal * -1) end
	self:SetMoveType(state.moveType)
	self:SetCollisionBounds(self.cotzClimbStandMins, self.cotzClimbStandMaxs)
	self:SetSaveValue("m_vecViewOffset", self.cotzClimbStandView)
	self:SetAngles(Angle(0, forward:Angle().y, 0))
	self:SetPos(position)
	self:SetGroundEntity(NULL)

	self.cotzNextClimbConsider = CurTime() + RECLIMB_DELAY
	self.cotzCombatScheduleDirty = true
	self.NextRun = 0
	clearSchedules(self)
	self:STALKERNPCOnClimbEnd(state, reason)
end

-- Lets go of the surface and throws itself at the target.
function ENT:STALKERNPCClimbDrop(target)
	local state = self.cotzClimbing
	if not state then return false end

	self:STALKERNPCEndClimb("drop")
	local position = self:GetPos()
	local aim = target:GetPos() + target:GetVelocity() * DROP_LEAD_SECONDS
	local height = math.max(position.z - aim.z, 0)
	local gravity = GetConVar("sv_gravity"):GetFloat()
	local fall = math.max(0.2, (math.sqrt(DROP_DOWN_SPEED ^ 2 + 2 * gravity * height) - DROP_DOWN_SPEED) / gravity)
	local across = clampLength(flat(aim - position) / fall, DROP_MAX_SPEED)
	if across:LengthSqr() > 1 then self:SetAngles(Angle(0, across:Angle().y, 0)) end
	self:SetVelocity(Vector(across.x, across.y, -DROP_DOWN_SPEED))
	if self.ClimbDropDamage > 0 then self:STALKERNPCStartPounce(target, self.ClimbDropDamage, DROP_REACH) end

	return true
end

-- Surfaces to climb ------------------------------------------------------------------------------------------

-- The nearest tall wall in a straight line, preferring ones near the goal. It must be reachable by walking
-- straight at it, which is the only path that exists without a navmesh.
function ENT:STALKERNPCFindClimbWall(goal)
	local position = self:GetPos()
	local origin = position + Vector(0, 0, ATTACH_PROBE_HEIGHT)
	local range = self.ClimbSearchRange
	local raised = origin + Vector(0, 0, self.ClimbMinWallHeight)
	local bearing = goal and (goal - position):Angle().y or math.Rand(0, 360)
	local count = goal and #SEARCH_BEARINGS or IDLE_DIRECTIONS
	local best, bestScore
	for index = 1, count do
		local yaw = math.rad(bearing + (goal and SEARCH_BEARINGS[index] or (index - 1) * 360 / count))
		local direction = Vector(math.cos(yaw), math.sin(yaw), 0)
		if surfaceTrace(origin, origin + direction * range) and math.abs(lineResult.HitNormal.z) < WALL_NORMAL_Z then
			local point, normal = lineResult.HitPos, lineResult.HitNormal
			local score = point:Distance(origin) + (goal and flat(point - goal):Length() or 0)
			if (not bestScore or score < bestScore)
				and surfaceTrace(raised, raised + direction * (point:Distance(origin) + APPROACH_STANDOFF))
				and math.abs(lineResult.HitNormal.z) < WALL_NORMAL_Z then
				bestScore = score
				best = {point = point, normal = normal, base = point + normal * APPROACH_STANDOFF}
			end
		end
	end

	return best
end

-- A nearby drop with a wall face below it, for climbing down to a target underneath.
function ENT:STALKERNPCFindClimbEdge(goal)
	local position = self:GetPos()
	local eye = position + Vector(0, 0, ATTACH_PROBE_HEIGHT)
	local bearing = (goal - position):Angle().y
	for _, offset in ipairs(SEARCH_BEARINGS) do
		local yaw = math.rad(bearing + offset)
		local direction = Vector(math.cos(yaw), math.sin(yaw), 0)
		for reach = EDGE_STEP, EDGE_REACH, EDGE_STEP do
			local point = position + direction * reach
			if surfaceTrace(eye, point + Vector(0, 0, ATTACH_PROBE_HEIGHT)) then break end
			if not surfaceTrace(point + Vector(0, 0, 30), point - Vector(0, 0, 50)) then
				if lineResult.StartSolid then break end
				local below = Vector(point.x, point.y, position.z - 30)
				if surfaceTrace(below, below - direction * (EDGE_STEP + 20))
					and math.abs(lineResult.HitNormal.z) < WALL_NORMAL_Z then
					local face, normal = lineResult.HitPos, lineResult.HitNormal
					local foot = face + normal * 12
					if surfaceTrace(foot, foot - Vector(0, 0, 1500)) and position.z - lineResult.HitPos.z >= EDGE_DROP then
						return {
							point = face, normal = normal, options = {descend = true},
							base = Vector(face.x, face.y, position.z) - direction * APPROACH_STANDOFF,
						}
					end
				end

				break
			end
		end
	end
end

-- Standing room on top of the wall it has just run out of, so it can pull itself over.
function ENT:STALKERNPCFindClimbLedge(surface, normal)
	local inward = flat(normal * -1)
	if inward:LengthSqr() < 0.01 then return end
	inward:Normalize()
	for reach = LEDGE_STEP / 2, LEDGE_REACH, LEDGE_STEP do
		local point = surface + inward * reach
		if surfaceTrace(point + Vector(0, 0, LEDGE_TOLERANCE), point - Vector(0, 0, 40))
			and lineResult.HitNormal.z > FLOOR_NORMAL_Z
			and math.abs(lineResult.HitPos.z - surface.z) < LEDGE_TOLERANCE then
			local top = lineResult.HitPos + Vector(0, 0, 2)
			if self:STALKERNPCCanStandAt(top) then return top end
		end
	end
end

-- Walks to a surface found by a search, then climbs it.
local function approach(actor, surface, options, hunting)
	local arrival = flat(surface.base - actor:GetPos()):LengthSqr() <= APPROACH_ARRIVAL_SQR
	if arrival then return actor:STALKERNPCStartClimb(surface.normal, surface.point, options) end

	clearGroundNavigation(actor)
	actor.cotzClimbApproach = {
		point = surface.point, normal = surface.normal, base = surface.base, options = options,
		hunting = hunting, expires = CurTime() + APPROACH_SECONDS,
	}
	clearSchedules(actor)
	actor:STALKERNPCMoveToPosition(surface.base, true)

	return true
end

local function updateApproach(actor, now)
	local target = actor.cotzClimbApproach
	local enemy = actor:GetEnemy()
	if now >= target.expires or (target.hunting ~= nil and target.hunting ~= IsValid(enemy)) then
		actor.cotzClimbApproach = nil
		actor.cotzNextClimbConsider = now + SEARCH_RETRY
		actor.NextRun = 0
		return
	end
	if flat(target.base - actor:GetPos()):LengthSqr() <= APPROACH_ARRIVAL_SQR then
		actor:STALKERNPCStartClimb(target.normal, target.point, target.options)
		return
	end
	if not actor:IsCurrentSchedule(SCHED_FORCED_GO_RUN) then actor:STALKERNPCMoveToPosition(target.base, true) end
end

local function considerIdleClimb(actor, now)
	if now < actor.cotzNextIdleClimb or actor.cotzCombatApproach or IsValid(actor.cotzCombatObjective) then return end
	actor.cotzNextIdleClimb = now + randomRange(actor.ClimbIdleInterval)
	if math.random() >= actor.ClimbIdleChance or not takeBudget() then return end

	local wall = actor:STALKERNPCFindClimbWall()
	if wall then
		approach(actor, wall, {idle = true, ceiling = math.random() < actor.ClimbCeilingChance}, false)
	end
end

local function considerObstacle(actor, enemy)
	local position = actor:GetPos()
	local toward = flat(enemy:GetPos() - position)
	toward:Normalize()
	local origin = position + Vector(0, 0, ATTACH_PROBE_HEIGHT)
	if not surfaceTrace(origin, origin + toward * OBSTACLE_REACH)
		or math.abs(lineResult.HitNormal.z) >= WALL_NORMAL_Z then return false end

	local point, normal = lineResult.HitPos, lineResult.HitNormal
	local raised = position + Vector(0, 0, actor.ClimbMinWallHeight)
	if not surfaceTrace(raised, raised + toward * OBSTACLE_REACH) then return false end

	return actor:STALKERNPCStartClimb(normal, point, {ascendTo = position.z + OBSTACLE_CLIMB})
end

-- Takes to the ceiling above an unsuspecting target instead of running straight at it.
local function considerCeilingHunt(actor, enemy, now)
	if now < (actor.cotzNextClimbHunt or 0) then return false end
	actor.cotzNextClimbHunt = now + HUNT_INTERVAL
	if math.random() >= actor.ClimbHuntChance or not takeBudget() then return false end

	local target = enemy:GetPos()
	local start = target + Vector(0, 0, 60)
	if not surfaceTrace(start, target + Vector(0, 0, HUNT_CEILING_MAX))
		or lineResult.HitPos.z - target.z < HUNT_CEILING_MIN then return false end
	local wall = actor:STALKERNPCFindClimbWall(target)
	if not wall then return false end
	local foot = wall.point + wall.normal * 12
	if not surfaceTrace(foot, foot + Vector(0, 0, HUNT_CEILING_MAX))
		or lineResult.HitPos.z - actor:GetPos().z < HUNT_CEILING_MIN then return false end

	return approach(actor, wall, {ascendTo = lineResult.HitPos.z - 20}, true)
end

-- Decides from the ground whether climbing helps. Runs at most twice a second, and searches share the
-- event controller's budget.
function ENT:STALKERNPCConsiderClimb()
	local now = CurTime()
	if now < (self.cotzNextClimbConsider or 0) then return end
	self.cotzNextClimbConsider = now + CONSIDER_INTERVAL
	if self.PlayingAnimation or self.cotzAbility or self.cotzPounce or self.cotzNavigationRecovery
		or not self:IsOnGround() then return end
	if self.cotzClimbApproach then
		updateApproach(self, now)
		return
	end

	local enemy = self:GetEnemy()
	if not IsValid(enemy) or enemy:Health() <= 0 then
		considerIdleClimb(self, now)
		return
	end
	if self.cotzPlayerVisible == false or now < (self.cotzNextClimbSearch or 0) then return end

	local position, target = self:GetPos(), enemy:GetPos()
	local height = target.z - position.z
	local blocked = self.cotzUnreachableRecovery ~= nil or self:IsUnreachable(enemy)
	if height > HIGH_TARGET or height < -LOW_TARGET then
		if not takeBudget() then return end
		self.cotzNextClimbSearch = now + SEARCH_RETRY
		local surface
		if height > 0 then
			surface = self:STALKERNPCFindClimbWall(target)
		else
			surface = self:STALKERNPCFindClimbEdge(target)
		end
		if surface then approach(self, surface, surface.options, true) end

		return
	end
	if blocked or not self:Visible(enemy) then
		if not takeBudget() then return end
		self.cotzNextClimbSearch = now + SEARCH_RETRY
		considerObstacle(self, enemy)

		return
	end

	local distanceSqr = flat(target - position):LengthSqr()
	if distanceSqr > HUNT_MIN_DISTANCE ^ 2 and distanceSqr < HUNT_MAX_DISTANCE ^ 2 then
		considerCeilingHunt(self, enemy, now)
	end
end

-- Movement on the surface ------------------------------------------------------------------------------------

local function climbEnemy(actor)
	local enemy = actor:GetEnemy()
	if not IsValid(enemy) or enemy:Health() <= 0 then return end

	return enemy
end

-- Drops on a target below. Geometry is checked before the sight trace, at a few checks per second.
function ENT:STALKERNPCTryClimbDrop(state, enemy, now)
	if now < (state.nextDropCheck or 0) or now < (self.cotzNextClimbDrop or 0)
		or self.cotzPlayerVisible == false then return false end
	state.nextDropCheck = now + DROP_CHECK_INTERVAL

	local position = self:GetPos()
	local offset = enemy:GetPos() - position
	local flatSqr = flat(offset):LengthSqr()
	local normalZ = state.normal.z
	local ceiling = normalZ < CEILING_NORMAL_Z and flatSqr <= self.ClimbDropRadius ^ 2
		and offset.z < -60 and offset.z > -self.ClimbDropMaxHeight
	local wall = math.abs(normalZ) < 0.5 and flatSqr <= WALL_DROP_RANGE ^ 2
		and offset.z < -WALL_DROP_HEIGHT and offset.z > -self.ClimbDropMaxHeight
	if not ceiling and not wall then return false end
	local start = position + state.normal * self.ClimbBodyHeight
	if surfaceTrace(start, enemy:WorldSpaceCenter()) then return false end

	self.cotzNextClimbDrop = now + DROP_RETRY

	return self:STALKERNPCClimbDrop(enemy)
end

local function combatDirection(actor, state, enemy)
	local position = actor:GetPos()
	local target = enemy:WorldSpaceCenter()
	if actor.cotzPlayerVisible == false then
		-- Pursue where the player was last seen, never their hidden position.
		target = actor.cotzPlayerPosition or target
	elseif state.normal.z < CEILING_NORMAL_Z then
		target = target + enemy:GetVelocity() * 0.5
	end
	if state.descend and target.z > position.z + HIGH_TARGET then state.descend = nil end
	if state.descend then return Vector(0, 0, -1) end
	if state.ascendTo and position.z < state.ascendTo and state.normal.z > CEILING_NORMAL_Z then
		return Vector(0, 0, 1)
	end
	state.ascendTo = nil

	local body = position + state.normal * actor.ClimbBodyHeight
	if body:DistToSqr(target) <= actor.ClimbHoldDistance ^ 2 then return end

	return target - position
end

-- Idle climbers wander, optionally make for the ceiling and lurk there, then come back down.
local function idleDirection(actor, state, now)
	local normalZ = state.normal.z
	if not state.idleUntil then
		local onCeiling = normalZ < CEILING_NORMAL_Z
		if not state.ceiling or onCeiling then
			state.idleUntil = now + randomRange(onCeiling and actor.ClimbCeilingSeconds or actor.ClimbWanderSeconds)
		elseif now - state.started > actor.ClimbMaxDuration / 2 then
			state.ceiling = nil
		else
			return Vector(0, 0, 1)
		end
	elseif now >= state.idleUntil then
		state.descend = true
	end
	-- A ceiling has no downward direction, so keep walking until a wall turns up.
	if state.descend then
		return normalZ < CEILING_NORMAL_Z and state.dir or Vector(0, 0, -1)
	end

	if now >= (state.nextTurn or 0) then
		state.nextTurn = now + math.Rand(1.5, 4)
		state.pausing = math.random() < 0.5
		local turn = math.rad(math.Rand(-80, 80))
		local side = state.normal:Cross(state.dir)
		state.wander = state.dir * math.cos(turn) + side * math.sin(turn)
	end
	if state.pausing then return end

	return state.wander
end

-- The world direction the climber wants to go, or nil to hold still. Override for other climbing styles.
function ENT:STALKERNPCClimbDirection(state, enemy, now)
	if enemy then
		state.idle, state.idleUntil, state.lostEnemyAt = nil, nil, nil

		return combatDirection(self, state, enemy)
	end
	if not state.idle then
		state.lostEnemyAt = state.lostEnemyAt or now
		if state.normal.z < CEILING_NORMAL_Z then
			state.idle, state.ascendTo = true, nil
		elseif now - state.lostEnemyAt > NO_ENEMY_SECONDS then
			state.idle, state.descend, state.ascendTo = true, true, nil
			state.idleUntil = now
		else
			return
		end
	end

	return idleDirection(self, state, now)
end

-- Finds the surface after one step: a wall ahead (inner corner), the surface underfoot, or the one around a
-- lip (outer corner). Returns its normal and where the origin belongs on it.
local function senseSurface(actor, state, position, base, step)
	local normal, direction = state.normal, state.dir
	local offset = actor.ClimbSurfaceOffset
	local origin = position + normal * offset
	local reach = actor.ClimbFrontReach + step
	if surfaceTrace(origin, origin + direction * reach) and lineResult.HitNormal:Dot(normal) < SAME_SURFACE_DOT then
		return lineResult.HitNormal, lineResult.HitPos + lineResult.HitNormal * offset, true
	end
	-- The side feelers take turns, which halves their cost at a few units of extra travel.
	state.side = -state.side
	local lateral = normal:Cross(direction)
	lateral:Normalize()
	lateral = lateral * (actor.ClimbBodyWidth * state.side)
	local sideOrigin = origin + lateral
	if surfaceTrace(sideOrigin, sideOrigin + direction * reach)
		and lineResult.HitNormal:Dot(normal) < SAME_SURFACE_DOT then
		return lineResult.HitNormal, lineResult.HitPos - lateral + lineResult.HitNormal * offset, true
	end

	if surfaceTrace(base + normal * (offset * 2), base - normal * (offset * 3)) then
		return lineResult.HitNormal, lineResult.HitPos + lineResult.HitNormal * offset
	end
	if lineResult.StartSolid then return normal, position end

	-- Halfway round an inside corner, that probe points diagonally between both faces. Probe straight at the
	-- face last touched.
	local touched = state.surfaceNormal
	if touched and surfaceTrace(base + touched * (offset * 2), base - touched * (offset * 3)) then
		return lineResult.HitNormal, lineResult.HitPos + lineResult.HitNormal * offset
	end

	local under = base - normal * (offset * 2)
	if surfaceTrace(under, under - direction * (offset * 5)) then
		return lineResult.HitNormal, lineResult.HitPos + lineResult.HitNormal * offset
	end
end

local function stepClimb(actor, state, speed, elapsed)
	local position = actor:GetPos()
	local normal, direction = state.normal, state.dir
	local offset = actor.ClimbSurfaceOffset
	local step = speed * elapsed
	local base = position + direction * step
	local newNormal, target, corner = senseSurface(actor, state, position, base, step)

	if not newNormal then
		if math.abs(normal.z) < 0.5 and direction.z > -0.3 and not state.descend then
			local ledge = actor:STALKERNPCFindClimbLedge(position - normal * offset, normal)
			if ledge then
				actor:STALKERNPCEndClimb("ledge", ledge)
				return
			end
		end
		state.lost = state.lost + elapsed
		if state.lost > LOST_GRACE then actor:STALKERNPCEndClimb("lost surface") end

		return
	end
	state.lost = 0
	state.surfaceNormal = Vector(newNormal.x, newNormal.y, newNormal.z)

	if newNormal.z > FLOOR_NORMAL_Z then
		if position.z > state.startPosition.z + LANDING_RISE or direction.z < -0.3 then
			local surface = target - newNormal * offset
			local landing = direction.z >= -0.3 and actor:STALKERNPCFindClimbLedge(surface, normal)
			if not landing then
				-- The floor is sensed from well above it; stand beside the wall at floor height.
				local away = flat(normal)
				if away:LengthSqr() > 0 then away:Normalize() end
				landing = surface + away * (actor.cotzClimbStandMaxs.x + 4) + Vector(0, 0, 2)
			end
			actor:STALKERNPCEndClimb("floor", landing)
			return
		end
		newNormal, target = normal, base
	end

	local settle = blend(corner and CORNER_RATE or SURFACE_RATE, elapsed, MAX_SURFACE_BLEND)
	local turned = normal + (newNormal - normal) * settle
	if turned:LengthSqr() < 0.01 then turned = Vector(newNormal.x, newNormal.y, newNormal.z) end
	turned:Normalize()
	local heading = onPlane(direction, turned)
	if heading:LengthSqr() < 0.0001 then heading = onPlane(normal * (corner and 1 or -1), turned) end
	heading:Normalize()
	state.normal, state.dir = turned, heading

	-- Position and normal settle at the same rate; if the turn outruns the movement, an inside corner leaves
	-- both surfaces out of the probes' reach.
	local newPosition = base + (target - base) * settle
	-- Keep the front of the body out of whatever lies ahead.
	local chest = newPosition + turned * actor.ClimbBodyHeight
	if surfaceTrace(chest, chest + heading * actor.ClimbBodyReach)
		and lineResult.HitNormal:Dot(turned) < SAME_SURFACE_DOT then
		newPosition = newPosition - heading * math.min(actor.ClimbBodyReach * (1 - lineResult.Fraction), step * 2)
	end

	if not util.IsInWorld(newPosition) or bit.band(util.PointContents(newPosition), CONTENTS_SOLID) ~= 0 then
		state.buried = state.buried + elapsed
		if state.buried > BURIED_SECONDS then actor:STALKERNPCEndClimb("buried") end

		return
	end
	state.buried = 0
	applyPose(actor, state, newPosition)
end

function ENT:STALKERNPCUpdateClimb()
	local state = self.cotzClimbing
	if not state then return end
	local now = CurTime()
	if now < state.nextUpdate then return end
	local elapsed = math.min(now - state.lastUpdate, MAX_STEP_SECONDS)
	state.lastUpdate = now
	local enemy = climbEnemy(self)
	state.nextUpdate = now + (enemy and ENGAGED_INTERVAL or IDLE_INTERVAL)

	local age = now - state.started
	if age > self.ClimbMaxDuration then
		if age > self.ClimbMaxDuration + TIMEOUT_GRACE then
			self:STALKERNPCEndClimb("timeout")
			return
		end
		state.descend = true
	end
	-- Attacks hold the climber in place.
	if self.PlayingAnimation or self.cotzAbility then
		state.stallAt = now + STALL_SECONDS
		return
	end
	if state.attach then
		if state.overLip and (age > ATTACH_SECONDS / 2 or (state.overLip - self:GetPos()):LengthSqr() < 16) then
			state.overLip = nil
		end
		local remaining = (state.overLip or state.attach) - self:GetPos()
		if not state.overLip and (remaining:LengthSqr() < 4 or age > ATTACH_SECONDS) then
			state.attach = nil
		else
			applyPose(self, state, self:GetPos() + remaining * blend(ATTACH_RATE, elapsed))
			return
		end
	end
	if enemy and self:STALKERNPCTryClimbDrop(state, enemy, now) then return end

	local wanted = self:STALKERNPCClimbDirection(state, enemy, now)
	if not wanted then
		state.stallAt = now + STALL_SECONDS
		if not enemy then state.nextUpdate = now + LURK_INTERVAL end
		return
	end
	local steer = onPlane(wanted, state.normal)
	if steer:LengthSqr() > 0.0001 then
		steer:Normalize()
		local direction = state.dir + (steer - state.dir) * blend(enemy and ENGAGED_TURN_RATE or IDLE_TURN_RATE, elapsed)
		direction = onPlane(direction, state.normal)
		if direction:LengthSqr() < 0.0001 then direction = steer end
		direction:Normalize()
		state.dir = direction
	end

	if now >= state.stallAt then
		if self:GetPos():DistToSqr(state.stallPosition) < STALL_DISTANCE_SQR then
			self:STALKERNPCEndClimb("stalled")
			return
		end
		state.stallAt, state.stallPosition = now + STALL_SECONDS, self:GetPos()
	end

	stepClimb(self, state, self.ClimbSpeed * (enemy and self.ClimbChaseSpeedScale or 1), elapsed)
end
