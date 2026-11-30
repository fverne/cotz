-- Run from the repository root: luatex --luaonly tests/metro_mutants_spec.lua
-- Loads every ported Metro mutant through GMod-style table inheritance, runs each of its abilities with the
-- real ability runner, and covers the behaviour a silent regression would break.
-- With METRO_MANIFEST=<path>, also writes the animations, sounds and particles each class asks for.
local fixture = dofile("tests/helpers/mutant_base.lua")
local checks = 0
local function check(value, message)
	checks = checks + 1
	assert(value, message)
end

-- Engine constants only need to be distinct values here.
local constants, nextConstant = {}, 1000
setmetatable(_G, {__index = function(_, key)
	if type(key) ~= "string" or not key:match("^[A-Z][A-Z0-9_]+$") or key == "ENT" then return end
	if not constants[key] then
		nextConstant = nextConstant + 1
		constants[key] = nextConstant
	end

	return constants[key]
end})

getmetatable(Vector()).__unm = function(a) return Vector(-a.x, -a.y, -a.z) end
color_black, angle_zero = {}, {}
SCREENFADE = {IN = 1, OUT = 2, PURGE = 4}
function Color(...) return {...} end
function Angle(pitch, yaw, roll)
	return {p = pitch, y = yaw, r = roll, Forward = function() return Vector(1, 0, 0) end}
end
math.ApproachAngle = function(current) return current end

local base = fixture.LoadBase("sv_abilities")
local requested = {}
local currentClass
local function request(kind, name)
	local entry = currentClass .. "|" .. kind .. "|" .. name
	requested[entry] = true
end

local sightBlocked, traceHit, nearby, created = false, false, {}, {}
util = {
	AddNetworkString = function() end,
	Effect = function() end,
	ScreenShake = function() end,
	ParticleTracerEx = function(name) request("particle", name) end,
	TraceLine = function(data) return {Hit = traceHit, HitPos = data.endpos, HitNormal = Vector(0, 0, 1)} end,
	TraceHull = function(data) return {Hit = traceHit, HitPos = data.endpos, HitNormal = Vector(1, 0, 0)} end,
}
EffectData = function() return setmetatable({}, {__index = function() return function() end end}) end
ParticleEffect = function(name) request("particle", name) end
ParticleEffectAttach = function(name) request("particle", name) end
sound = {Add = function() end, Play = function() end}
ents = {FindInSphere = function() return nearby end}
ix = nil

local function classSource(name, file)
	return "lua/entities/" .. name .. "/" .. file
end

-- Mirrors table.Inherit, which merges child and parent tables key by key.
local function inherit(child, parent)
	for key, value in pairs(parent) do
		if child[key] == nil then
			child[key] = value
		elseif type(child[key]) == "table" and type(value) == "table" then
			inherit(child[key], value)
		end
	end

	return child
end

local function copy(value)
	if type(value) ~= "table" or getmetatable(value) then return value end
	local result = {}
	for key, item in pairs(value) do result[key] = copy(item) end

	return result
end

local loaded = {}
local function loadClass(name)
	if loaded[name] then return copy(loaded[name]) end

	local previous = ENT
	ENT = {}
	AddCSLuaFile = function() end
	include = function(file)
		if file == "STALKERNPCBaseVars.lua" then
			dofile("lua/stalkernpcbasevars.lua")
		else
			dofile(classSource(name, file))
		end
	end
	dofile(classSource(name, "init.lua"))
	local class = ENT
	ENT = previous
	assert(class.Base, name .. " declares no base")
	if class.Base ~= "stalker_ai" then inherit(class, loadClass(class.Base)) end
	loaded[name] = class

	return copy(class)
end

local baseclasses = {
	stalker_ai = {STALKERNPCKill = function() end},
}
baseclass = {Get = function(name) return baseclasses[name] end}

local function target(position, extra)
	local entity = fixture.Target(position, extra)
	entity.player = true
	entity.Alive = function(self) return self.health > 0 end
	entity.Freeze = function(self, frozen) self.frozen = frozen end
	entity.ScreenFade = function() end
	entity.ViewPunch = function() end
	entity.SetVelocity = function(self, velocity) self.pushed = velocity end
	entity.GetForward = function() return Vector(1, 0, 0) end
	entity.GetShootPos = function(self) return self.position + Vector(0, 0, 64) end
	entity.GetAimVector = function(self) return self.aim or Vector(1, 0, 0) end
	entity.FlashlightIsOn = function(self) return self.flashlight == true end
	entity.GetNWBool = function() return false end
	entity.GetActiveWeapon = function() end

	return entity
end

local sequenceNames = {}
local function spawn(name)
	currentClass = name
	local class = loadClass(name)
	local actor = fixture.Actor(base)
	-- Class fields and methods shadow the recording stubs only where the class defines them.
	local stubs = {}
	for key, value in pairs(actor) do stubs[key] = value end
	for key, value in pairs(class) do actor[key] = value end
	for _, key in ipairs({"Abilities", "MetroSwings"}) do actor[key] = class[key] end
	actor.class = name
	actor.MeleeAttackSequence, actor.MeleeDamageCount = {}, {}
	actor.melee, actor.triggered, actor.summoned = {}, {}, 0
	local noops = {
		"SetModel", "SetBloodColor", "SetSkin", "SetMaxHealth", "SetMaterial", "DrawShadow", "SetNoDraw",
		"SetCollisionGroup", "SetAutomaticFrameAdvance", "SetMovementActivity", "StopParticles",
		"STALKERNPCWake", "STALKERNPCStopFlight",
	}
	for _, method in ipairs(noops) do actor[method] = function() end end
	actor.SetBodygroup = function(self, group, value) self.networked["bodygroup" .. group] = value end
	actor.FindBodygroupByName = function() return 1 end
	actor.SetMaxHealth = function(self, health) self.maxHealth = health end
	actor.GetCollisionGroup = function() return 1 end
	actor.OBBMins = function() return Vector(-16, -16, 0) end
	actor.OBBMaxs = function() return Vector(16, 16, 40) end
	actor.EntIndex = function() return 1 end
	actor.GetCycle = function() return 0 end
	actor.SetCycle = function() end
	actor.Visible = function() return not sightBlocked end
	actor.SetLocalVelocity = function(self, velocity) self.localVelocity = velocity end
	actor.LookupAttachment = function() return 1 end
	actor.LookupSequence = function(_, sequence)
		request("sequence", sequence)
		sequenceNames[#sequenceNames + 1] = sequence

		return 1, 1
	end
	actor.EmitSound = function(self, soundName)
		request("sound", soundName)
		self.sounds[#self.sounds + 1] = soundName
	end
	actor.STALKERNPCPlayAnimation = function(self, animation, index)
		if type(animation) == "string" then request("sequence", animation) end
		stubs.STALKERNPCPlayAnimation(self, animation, index)
	end
	actor.STALKERNPCInit = function(self)
		request("model", self.Model)
		if self.Abilities then self:STALKERNPCInitAbilities() end
	end
	actor.STALKERNPCCreateMeleeTable = function()
		return {damage = {}, damagetype = {}, distance = {}, radius = {}, time = {}, bone = {}}
	end
	actor.STALKERNPCSetMeleeParams = function(self, index, sequence, count, melee, hit, miss)
		request("sequence", sequence)
		for _, list in ipairs({hit, miss}) do
			for _, soundName in ipairs(list) do request("sound", soundName) end
		end
		for _, seconds in ipairs(melee.time) do
			-- The base fires a hit 0.2 seconds before its table time.
			request("hit", string.format("%s@%.2f", sequence, seconds - 0.2))
		end
		self.melee[index] = melee
		self.MeleeAttackSequence[index], self.MeleeDamageCount[index] = sequence, count
	end
	actor.STALKERNPCCanAttackThis = function() return true end
	actor.STALKERNPCPredictAim = function(_, enemy) return enemy:WorldSpaceCenter() end
	actor.STALKERNPCNavigationGround = function(_, position) return position end
	actor.STALKERNPCAbilityPulse = function(self) self.pulses = (self.pulses or 0) + 1 end
	actor.STALKERNPCAbilityGroundSlam = function(self) self.slams = (self.slams or 0) + 1 end
	actor.STALKERNPCAbilityDust = function() end
	actor.STALKERNPCStartPounce = function(self, victim) self.cotzPounce = {target = victim} end
	actor.STALKERNPCAbilityLaunchProjectile = function(self, class_) self.launched = class_ end
	actor.STALKERNPCSpawnSummon = function(self, summonClass)
		self.summoned = self.summoned + 1
		created[#created + 1] = summonClass

		return {valid = true, Health = function() return 10 end}
	end
	actor.STALKERNPCEndClimb = function(self, reason)
		self.cotzClimbing = nil
		self.climbEnded = reason
	end
	actor:Initialize()
	-- Voice scripts are requested with the number the base appends.
	for _, field in ipairs({"PainSound", "DieSound", "MeleeSound", "IdlingSound", "ChasingSound"}) do
		if actor[field .. "Enabled"] then request("sound", actor[field].name .. "1") end
	end
	for _, field in ipairs({"IdleSequence", "FlightMoveSequence", "ClimbMoveSequence"}) do
		if class[field] and (field ~= "ClimbMoveSequence" or class.CanClimb) then request("sequence", class[field]) end
	end
	if class.MetroCall then request("sequence", class.MetroCall.sequence) end

	return actor
end

local CLASSES = {
	"watchman", "watchman_alpha", "watchman_red", "watchman_injured", "watchman_pup", "lurker",
	"nosalis", "nosalis_hunter", "nosalis_radioactive", "nosalis_deformed", "nosalis_novosib",
	"nosalis_female", "nosalis_rhino", "darkone", "darkone_guard", "darkone_king",
	"demon", "demon_devil", "demon_baby", "spiderbug", "spiderbug_female", "spiderbug_hatchling",
	"spiderbug_spitter", "spiderbug_electric", "spiderbug_matriarch", "spiderbug_small",
}

local function abilityNames(actor)
	local names = {}
	for _, ability in ipairs(actor.Abilities or {}) do names[#names + 1] = ability.name end

	return table.concat(names, ",")
end

for _, short in ipairs(CLASSES) do
	local name = "npc_mutant_" .. short
	fixture.now, fixture.errors = 100, {}
	traceHit, sightBlocked = false, false
	local actor = spawn(name)
	check(#fixture.errors == 0, name .. " has invalid abilities: " .. table.concat(fixture.errors))
	check(actor.PoachingType or actor.noRagdoll, name .. " has no harvest")
	check(actor.health > 0 and actor.maxHealth == actor.health, name .. " spawns with full health")
	if actor.melee[1] then
		for _ = 1, 20 do
			local index = actor:STALKERNPCSelectMeleeAttack()
			check(actor.melee[index], name .. " selects a melee that does not exist")
			check(not actor.MetroSwings[index].leapOnly, name .. " swings its leap attack on the spot")
		end
	end

	for _, ability in ipairs(actor.Abilities or {}) do
		local callbacks = {ability.canUse, ability.validate, ability.onFinish}
		for _, phase in ipairs(ability.phases) do callbacks[#callbacks + 1] = phase.method end
		for _, method in pairs(callbacks) do
			check(actor[method], name .. " " .. ability.name .. " lacks " .. tostring(method))
		end
		if ability.navigationLeap then
			check(actor.navigationLeapRange and actor.navigationLeapAimHeight and actor.navigationLeapSpeed,
				name .. " cannot aim its leap")
		end
		for _, phase in ipairs(ability.phases) do
			if phase.melee then check(actor.melee[phase.melee], name .. " " .. ability.name .. " has no swing") end
		end

		-- Run the ability to completion against a nearby player, then again with the target gone.
		for _, present in ipairs({true, false}) do
			actor.cotzAbility, actor.PlayingAnimation = nil, false
			actor.cotzAbilityReady[ability.name] = 0
			actor.enemy = target(Vector(120, 0, 0))
			check(actor:STALKERNPCStartAbility(ability, actor.enemy), name .. " " .. ability.name .. " starts")
			if not present then actor.enemy = nil end
			for _ = 1, 400 do
				if not actor.cotzAbility then break end
				fixture.now = fixture.now + 0.1
				actor.PlayingAnimation = false
				actor:STALKERNPCUpdateAbility()
				if actor.cotzAbility then actor:MetroThink(fixture.now) end
			end
			check(not actor.cotzAbility, name .. " " .. ability.name .. " finishes")
		end
	end
	check(#fixture.errors == 0, name .. " reported ability errors: " .. table.concat(fixture.errors))
end

-- Variants must not inherit swings or powers their own definition leaves out.
check(#spawn("npc_mutant_watchman_pup").melee == 1, "the pup has only its own bite")
check(#spawn("npc_mutant_watchman_injured").melee == 3, "the injured watchman has no leap swing")
check(#spawn("npc_mutant_watchman").melee == 4, "adult watchmen have three swings and a leap")
check(abilityNames(spawn("npc_mutant_watchman_pup")) == "call", "pups only call for help")
check(abilityNames(spawn("npc_mutant_darkone")) == "grab,surge,blast", "Dark Ones have no nova")
check(abilityNames(spawn("npc_mutant_darkone_guard")) == "blast", "guards only blast")
check(abilityNames(spawn("npc_mutant_darkone_king")) == "nova,grab,surge,blast", "the king has every power")
check(abilityNames(spawn("npc_mutant_nosalis")) == "", "ordinary nosalises have no abilities")
check(abilityNames(spawn("npc_mutant_nosalis_hunter")) == "leap", "hunters leap")
check(abilityNames(spawn("npc_mutant_demon_baby")) == "", "baby demons only bite")
check(abilityNames(spawn("npc_mutant_demon_devil")) == "slam", "devils slam")
check(abilityNames(spawn("npc_mutant_spiderbug_electric")) == "flip,discharge,spit",
	"electric spiderbugs zap and spit")
check(abilityNames(spawn("npc_mutant_spiderbug")) == "flip", "ordinary spiderbugs only flip")

-- A grabbed player is always released, including when the Dark One dies mid-grab.
do
	fixture.now = 100
	local dark = spawn("npc_mutant_darkone")
	local victim = target(Vector(80, 0, 0))
	dark.enemy = victim
	local function seize()
		dark.cotzAbility, dark.PlayingAnimation = nil, false
		dark.cotzAbilityReady.grab = 0
		check(dark:STALKERNPCStartAbility(dark.cotzAbilityByName.grab, victim), "the grab starts")
		fixture.now = fixture.now + 0.8
		dark:STALKERNPCUpdateAbility()
		check(victim.frozen == true, "the grab freezes its victim")
	end

	seize()
	dark:STALKERNPCAbandonAbility()
	check(victim.frozen == false, "abandoning the grab releases the victim")

	seize()
	fixture.now = fixture.now + 1.2
	dark:STALKERNPCUpdateAbility()
	check(victim.damage[#victim.damage].Damage == 28, "the grab deals psychic damage")
	fixture.now = fixture.now + 1.3
	dark:STALKERNPCUpdateAbility()
	check(victim.frozen == false, "the grab lets go before it ends")

	seize()
	victim.position = Vector(900, 0, 0)
	dark:STALKERNPCUpdateAbility()
	check(not dark.cotzAbility and victim.frozen == false, "pulling a victim away breaks the grab")
end

-- A held flashlight beam rolls a spiderbug onto its back, where it takes double damage.
do
	fixture.now = 100
	local bug = spawn("npc_mutant_spiderbug")
	local client = target(Vector(-200, 0, 0), {flashlight = true})
	client.aim = (bug:WorldSpaceCenter() - client:GetShootPos()):GetNormalized()
	bug.enemy = client
	local function think(count)
		for _ = 1, count do
			fixture.now = fixture.now + 0.25
			bug:MetroThink(fixture.now)
		end
	end
	local function hurt()
		return bug:STALKERNPCDamageTake({IsDamageType = function() return false end}, 1)
	end

	think(5)
	check(not bug.cotzAbility and hurt() == 1, "a short flash does nothing")
	client.flashlight = false
	think(8)
	check(bug.cotzLightExposure == 0, "exposure fades in the dark")
	client.flashlight = true
	think(6)
	check(bug.cotzAbility and bug.cotzAbility.definition.name == "flip", "held light flips it")
	check(hurt() == 2, "a flipped spiderbug takes double damage")
	check(bug:STALKERNPCDamageTake({IsDamageType = function(_, kind) return kind == DMG_BURN end}, 1) == 4,
		"fire doubles that again")

	bug.cotzAbility, bug.cotzLightExposure, bug.cotzClimbing = nil, 0, {}
	think(6)
	check(bug.climbEnded == "light", "light drives a climber off its surface")

	client.aim = Vector(0, 1, 0)
	bug.cotzLightExposure = 0
	think(8)
	check(bug.cotzLightExposure == 0, "a beam pointed elsewhere does not count")
end

-- Summons are capped.
do
	local matriarch = spawn("npc_mutant_spiderbug_matriarch")
	for _ = 1, 4 do matriarch:MatriarchBirth() end
	check(matriarch.summoned == 6 and not matriarch:MatriarchCanBirth(), "the brood is capped at six")
	local rhino = spawn("npc_mutant_nosalis_rhino")
	for _ = 1, 4 do rhino:RhinoCallEscorts() end
	check(rhino.summoned == 3 and not rhino:RhinoCanRoar(), "the rhino keeps at most three escorts")
end

-- A charge strikes each victim once and a crash cannot kill the rhino.
do
	fixture.now = 100
	local rhino = spawn("npc_mutant_nosalis_rhino")
	local victim = target(Vector(100, 0, 0))
	rhino.enemy, nearby = victim, {victim}
	rhino:STALKERNPCStartAbility(rhino.cotzAbilityByName.charge, victim)
	fixture.now = fixture.now + 1
	rhino:STALKERNPCUpdateAbility()
	local state = rhino.cotzAbility
	check(state and state.charging, "the charge starts after its windup")
	rhino:RhinoStrike(state)
	rhino:RhinoStrike(state)
	check(#victim.damage == 1, "a charge hits a victim once")
	rhino.health = 3
	traceHit = true
	fixture.now = fixture.now + 0.1
	rhino:MetroThink(fixture.now)
	check(rhino.health == 1, "a crash never kills")
	check(rhino.cotzAbility and rhino.cotzAbility.definition.name == "crash", "a crash staggers the rhino")
	traceHit, nearby = false, {}
end

local manifest = os.getenv("METRO_MANIFEST")
if manifest then
	local lines = {}
	for entry in pairs(requested) do lines[#lines + 1] = entry end
	table.sort(lines)
	local output = assert(io.open(manifest, "w"))
	output:write(table.concat(lines, "\n"), "\n")
	output:close()
end

print(string.format("PASS: %d Metro mutant checks", checks))
