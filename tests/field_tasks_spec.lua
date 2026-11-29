function Angle(p, y, r) return {p = p, y = y, r = r} end
-- Run from the addon root: luatex --luaonly tests/field_tasks_spec.lua
local checks = 0
local function check(value, message)
	checks = checks + 1
	assert(value, message)
end

local vectorMeta = {}
vectorMeta.__index = vectorMeta
function Vector(x, y, z) return setmetatable({x = x, y = y, z = z}, vectorMeta) end
function vectorMeta.__add(a, b) return Vector(a.x + b.x, a.y + b.y, a.z + b.z) end
function vectorMeta.__sub(a, b) return Vector(a.x - b.x, a.y - b.y, a.z - b.z) end
function vectorMeta.__mul(a, b) return Vector(a.x * b, a.y * b, a.z * b) end
function vectorMeta.__tostring(a) return a.x .. ":" .. a.y .. ":" .. a.z end
function vectorMeta:LengthSqr() return self.x ^ 2 + self.y ^ 2 + self.z ^ 2 end
function vectorMeta:DistToSqr(other) return (self - other):LengthSqr() end
isvector = function(value) return getmetatable(value) == vectorMeta end
IsValid = function(value) return type(value) == "table" and not value.invalid end
istable = function(value) return type(value) == "table" end
local function copy(value)
	if isvector(value) then return Vector(value.x, value.y, value.z) end
	if type(value) ~= "table" then return value end
	local result = {}
	for key, entry in pairs(value) do result[key] = copy(entry) end

	return result
end
table.Copy = copy
table.Shuffle = function() end
math.Rand = function(a, b) return (a + b) / 2 end
math.Clamp = function(value, a, b) return math.max(a, math.min(b, value)) end
math.atan2 = math.atan2 or function(y, x) return math.atan(y, x) end
SERVER, CLIENT = true, false
PLUGIN = {}
local now, map, blocked = 1000, "rp_marsh_cs", false
CurTime = function() return now end
os.time = function() return now end
game = {GetMap = function() return map end}
MASK_SOLID, MASK_PLAYERSOLID_BRUSHONLY, CONTENTS_PLAYERCLIP = 1, 2, 4
vector_origin = Vector(0, 0, 0)
local clipBoundary, aiDisabled
GetConVar = function(name)
	assert(name == "ai_disabled")
	return {GetInt = function() return aiDisabled and 1 or 0 end}
end
util = {
	AddNetworkString = function() end,
	TraceLine = function(trace)
		return {Hit = clipBoundary and (trace.start.x < clipBoundary) ~= (trace.endpos.x < clipBoundary)}
	end,
	TraceHull = function(trace)
		return {Hit = not blocked, StartSolid = blocked, HitNormal = Vector(0, 0, 1),
			HitPos = trace.start - Vector(0, 0, 32)}
	end,
	IsInWorld = function() return true end,
}
local markers, lastMarker, lastNetwork, lastRecipient = 0
local networkStrings = {}
net = {Receive = function() end, Start = function(name) lastNetwork, networkStrings = name, {} end,
	WriteVector = function(position) lastMarker = position end,
	WriteString = function(value) networkStrings[#networkStrings + 1] = value end, WriteUInt = function() end,
	Send = function(client) markers, lastRecipient = markers + 1, client end}
netstream = {Start = function() end}
hook = {Add = function() end, Run = function() end}
timer = {Simple = function() end}
SortedPairs = pairs
local playerMeta = {}
FindMetaTable = function() return playerMeta end
ix = {jobs = {list = {}, jobsbycategory = {}}, plugin = {list = {}},
	item = {list = {}}, char = {loaded = {}}, taskRewards = {},
	config = {Get = function(_, default) return default end}, progression = {GetNPCFromName = function() end},
	dialogue = {notifyMoneyReceive = function() end, notifyReputationReceive = function() end}}
ix.plugin.Get = function(id) return ix.plugin.list[id] end
local players, objects, callbacks = {}, {}, {}
player = {Iterator = function() return ipairs(players) end}
ents = {Create = function(class)
	local entity = {class = class, health = 100}
	function entity:SetPos(position) self.position = position end
	function entity:GetPos() return self.position end
	function entity:SetModel(model) self.model = model end
	function entity:SetNWString(key, value) self[key] = value end
	function entity:GetModelBounds()
		assert(self.model, "SetModel precedes reading bounds")
		return Vector(-8, -8, 0), Vector(8, 8, 16)
	end
	function entity:Spawn() end
	function entity:SetNoDraw(value) self.hidden = value end
	function entity:SetNotSolid(value) self.notSolid = value end
	function entity:DrawShadow(value) self.shadow = value end
	function entity:Remove() self.invalid = true end
	function entity:GetClass() return self.class end
	function entity:SetHealth(health) self.health = health end
	function entity:Health() return self.health end
	function entity:DropToFloor() self.droppedToFloor = true end
	function entity:SetEnemy(enemy) self.enemy = enemy end
	function entity:GetEnemy() return self.enemy end
	function entity:IsOnGround() return true end
	function entity:StopMoving() self.stopped = true end
	function entity:SetLocalVelocity(velocity) self.velocity = velocity end
	function entity:STALKERNPCNavigationBusy() return self.busy end
	function entity:STALKERNPCEnemyInMeleeRange() return self.inMeleeRange and 2 or 0 end
	function entity:UpdateEnemyMemory() end
	function entity:Visible() return not self.hidden end
	objects[#objects + 1] = entity

	return entity
end}

local base = "gamemodes/ix_cotz/plugins/jobsystem/"
dofile("gamemodes/ix_cotz/schema/libs/sh_economystats.lua")
ix.jobs = ix.jobs or {}
ix.jobs.field = ix.jobs.field or {}
ix.taskRewards = ix.taskRewards or {}
ix.taskRewards.HasUnclaimedRewards = function() return false end
for _, name in ipairs({"settings", "rewardsettings", "fieldsettings", "killcredit", "regionalcatalogue"}) do
	dofile("gamemodes/ix_cotz/plugins/jobsystem/definitions/sh_" .. name .. ".lua")
end
dofile(base .. "libs/sh_fieldtasks.lua")
dofile(base .. "libs/sh_jobs.lua")
dofile(base .. "sv_jobs.lua")
dofile(base .. "sv_fieldplacement.lua")
dofile(base .. "sv_fieldassignment.lua")
dofile(base .. "sv_fieldactions.lua")
dofile(base .. "sv_fieldtasks.lua")
dofile(base .. "sv_deaddrops.lua")
dofile(base .. "sv_cargo.lua")
dofile(base .. "sv_fielddefence.lua")
ITEM = {functions = {}}
dofile(base .. "items/base/sh_jobcargo.lua")
local cargoBase = ITEM
for _, id in ipairs({"job_recovery_case", "job_sensor_recorder", "job_signal_transmitter",
	"job_dead_drop_parcel", "job_research_results"}) do
	ITEM = {}
	dofile(base .. "items/jobcargo/sh_" .. id .. ".lua")
	ix.item.list[id] = setmetatable(ITEM, {__index = cargoBase})
end
ix.jobs.register = function(definition, id)
	ix.jobs.list[id] = definition
	for _, category in ipairs(definition.categories) do
		ix.jobs.jobsbycategory[category] = ix.jobs.jobsbycategory[category] or {}
		table.insert(ix.jobs.jobsbycategory[category], id)
	end
end
dofile(base .. "definitions/sh_fieldjobs.lua")
local function points()
	ix.plugin.list = {
		hidestashspawner = {stashspawnpoints = {[map] = {{Vector(1000, 0, 0), "stash"}}}},
		eventcontroller = {eventpoints = {[map] = {
			{Vector(1000, 0, 0), "Test event area", "swamps_outside_easy"},
			{Vector(2000, 0, 0), "Test event area", "swamps_outside_hard"},
		}}},
		radiationcontroller = {radiationpoints = {[map] = {{Vector(3000, 0, 0), "Test event area"}}}},
		anomalycontroller = {anomalypoints = {[map] = {{Vector(4000, 0, 0), "Test event area"}}}},
	}
end
points()
local originalProviders = ix.plugin.list
ix.plugin.list = {eventcontroller = {eventpoints = {[map] = {
	{Vector(1000, 0, 0), "Test event area", "swamps_outside_easy"},
	{Vector(4000, 0, 0), "Test event area", "swamps_outside_hard"},
}}}}
for _, kind in ipairs({"recovery", "sensor", "triangulation", "deadDrop"}) do
	check(ix.jobs.field.IsAvailable(ix.jobs.list["field_" .. kind .. "_easy"]),
		kind .. " can use event points without stash or hazard providers")
end
local site, approaches, siteName = ix.jobs.field.SelectDefenceSite(ix.jobs.field.settings.defence, map)
check(site and #approaches > 0, "event points provide defence sites and approaches")
check(siteName == "Test event area", "defence selection returns the selected eventadd location text")
local namedSite = ix.jobs.field.SelectDefenceSite(ix.jobs.field.settings.defence, map, function(point, name)
	return name == "Test event area" and point.x == 4000
end)
check(namedSite and namedSite.x == 4000, "site filters can inspect names without recollecting point data")
for _, prefix in ipairs({"swamps", "garbage", "waystation", "pripyat"}) do
	local rows = {
		{Vector(500, 0, 0), "Building", prefix .. "_building"},
		{Vector(750, 0, 0), "Underground", prefix .. "_underground"},
		{Vector(1000, 0, 0), "Outside easy", prefix .. "_outside_easy"},
		{Vector(2000, 0, 0), "Outside hard", prefix .. "_outside_hard"},
		{Vector(2500, 0, 0), "Sniper spot", prefix .. "_sniperspot"},
		{Vector(3000, 0, 0), "Untagged"},
		{Vector(3500, 0, 0), "Unknown", prefix .. "_outside_easy_extra"},
	}
	ix.plugin.list.eventcontroller.eventpoints[map] = rows
	local selected, selectedApproaches = ix.jobs.field.SelectDefenceSite(ix.jobs.field.settings.defence, map)
	check(selected and (selected.x == 1000 or selected.x == 2000), prefix .. " sampler uses outside points only")
	check(#selectedApproaches == 1 and selectedApproaches[1][1] == (selected.x == 1000 and 2000 or 1000),
		prefix .. " attackers use outside points only")
	check(#ix.jobs.field.CollectPoints({"event"}, map) == #rows, "other field tasks retain every event category")
	local hardSite = ix.jobs.field.SelectDefenceSite(ix.jobs.field.settings.defence, map,
		function(point) return point.x == 2000 end)
	check(hardSite and hardSite.x == 2000, "outside hard also provides a sampler site")
	rows[4][3] = prefix .. "_building"
	check(ix.jobs.field.SelectDefenceSite(ix.jobs.field.settings.defence, map) == nil,
		"an indoor approach cannot enable a lone outdoor site")
end
ix.jobs.field.sources.testAuthored = {plugin = "townnpcs", key = "defencePoints"}
ix.plugin.list.townnpcs = {defencePoints = {[map] = {
	{Vector(1000, 0, 0), "Authored site", "swamps_outside_easy"},
	{Vector(2000, 0, 0), "Authored approach", "swamps_outside_hard"},
}}}
local authoredSettings = copy(ix.jobs.field.settings.defence)
authoredSettings.sources, authoredSettings.attackSources = {"testAuthored"}, {"testAuthored"}
check(ix.jobs.field.SelectDefenceSite(authoredSettings, map) == nil, "defence requires eventcontroller points")
ix.jobs.field.sources.testAuthored = nil
ix.plugin.list = originalProviders
local presetMap = "preset_destination"
local presetRows = {
	{Vector(1000, 0, 0), "Test event area", "swamps_outside_easy"},
	{Vector(4000, 0, 0), "Test event area", "swamps_outside_hard"},
}
ix.plugin.list.firsttimesetup = {map_presets = {[presetMap] = {
	plugindata = {eventcontroller = presetRows},
}}}
check(#ix.jobs.field.CollectPoints({"event"}, presetMap) == 2, "missing destination data reads FTS coordinates")
check(ix.jobs.field.IsAvailable({fieldType = "sensor", fieldMap = presetMap}), "FTS enables destination sensors")
check(ix.jobs.field.SelectRoute(ix.jobs.field.settings.deadDrop, presetMap) ~= nil, "FTS enables destination routes")
local presetSite, presetApproaches, presetName =
	ix.jobs.field.SelectDefenceSite(ix.jobs.field.settings.defence, presetMap)
check(presetSite ~= nil and #presetApproaches > 0, "FTS enables destination defence")
check(presetName == "Test event area", "FTS defence returns the same location metadata as saved points")
presetRows[2][3] = "swamps_building"
check(ix.jobs.field.SelectDefenceSite(ix.jobs.field.settings.defence, presetMap) == nil,
	"FTS defence applies the same outside-only filter")
presetRows[2][3] = "swamps_outside_hard"
originalProviders.eventcontroller.eventpoints[presetMap] = {}
check(#ix.jobs.field.CollectPoints({"event"}, presetMap) == 0, "explicitly empty saved map overrides FTS")
originalProviders.eventcontroller.eventpoints[presetMap] = {{Vector(7000, 0, 0), "Test event area"}}
local savedPoints = ix.jobs.field.CollectPoints({"event"}, presetMap)
check(#savedPoints == 1 and savedPoints[1].x == 7000, "saved destination edits override FTS")
check(#presetRows == 2 and presetRows[1][1].x == 1000, "FTS collection leaves presets unchanged")
originalProviders.eventcontroller.eventpoints[presetMap] = nil
ix.plugin.list.firsttimesetup = nil
ix.jobs.field.pools.combined = {"packages", "rf", "gas", "combined"}
check(#ix.jobs.field.CollectPoints({"combined", "event"}, map) == 4, "pools combine, deduplicate and bound recursion")
check(#ix.jobs.field.CollectPoints({"combined"}, "missing") == 0, "missing maps are empty")
check(#ix.plugin.list.eventcontroller.eventpoints[map] == 2, "collection never changes source tables")
check(ix.jobs.field.IsAvailable(ix.jobs.list.field_recovery_easy), "configured job is available")
check(not ix.jobs.field.IsAvailable(ix.jobs.list.field_recovery_hard), "absent target-map data hides the offer")
check(ix.jobs.getJobFromCategory({"missing"}) == nil, "empty categories do not crash preview generation")
check(ix.jobs.getJobFromCategory({"field_recovery_hard"}) == nil, "unavailable field jobs are filtered")

local serial = 0
local function actor()
	serial = serial + 1
	local character = {id = serial, jobs = {}, data = {}, money = 0}
	function character:GetID() return self.id end
	function character:GetJobs() return copy(self.jobs) end
	function character:SetJobs(jobs) self.jobs = copy(jobs) end
	function character:GetData(key, default) if self.data[key] ~= nil then return self.data[key] end return default end
	function character:SetData(key, value) self.data[key] = copy(value) end
	function character:Save() end
	function character:GiveMoney(amount) self.money = self.money + amount end
	function character:CanCarry() return not self.overweight end
	local inventory = {items = {}, full = false, id = serial}
	function inventory:GetID() return self.id end
	function inventory:GetItems() return self.items end
	function inventory:FindEmptySlot() if not self.full then return 1, 1 end end
	function character:GetInventory() return inventory end
	local client = setmetatable({character = character, position = Vector(0, 0, 0), notices = {}}, {__index = playerMeta})
	function client:GetCharacter() return self.character end
	function client:GetPos() return self.position end
	function client:GetForward() return Vector(1, 0, 0) end
	function client:GetNetVar() return false end
	function client:Alive() return not self.dead end
	function client:IsRestricted() return false end
	function client:SteamID64() return "owner" .. serial end
	function client:Notify(text) self.notices[#self.notices + 1] = text end
	client.NotifyLocalized = client.Notify
	function client:addReputation() end
	function character:GetPlayer() return client end
	ix.char.loaded[serial] = character
	players[#players + 1] = client

	return client, character, inventory
end
ix.jobs.RecordLeaderboardTask = function() end

local itemSerial = 0
local lastItem
ix.item.Instance = function(_, id, data, _, _, callback)
	callbacks[#callbacks + 1] = function()
		itemSerial = itemSerial + 1
		local item = setmetatable({uniqueID = id, data = data, id = itemSerial}, {__index = ix.item.list[id]})
		function item:GetData(key, default)
			if self.data[key] ~= nil then return self.data[key] end
			return default
		end
		function item:SetData(key, value) self.data[key] = value end
		function item:Remove()
			self.removed = true
			for _, character in pairs(ix.char.loaded) do
				character:GetInventory().items[self.id] = nil
			end
		end
		function item:Transfer(invID)
			local inventory = ix.char.loaded[invID]:GetInventory()
			if self:CanTransfer(nil, inventory) == false then return false, "notAllowed" end
			if inventory.full then return false, "noFit" end
			inventory.items[self.id] = self
			return true
		end
		lastItem = item
		callback(item)
	end
end
local function flush()
	local pendingCallbacks = callbacks
	callbacks = {}
	for _, callback in ipairs(pendingCallbacks) do callback() end
end
ix.util = {PlayerPerformBlackScreenAction = function(_, _, _, callback) callback() end}
ix.util.PlayerPerformItemAction = function(client, _, ...)
	return ix.util.PlayerPerformBlackScreenAction(client, ...)
end

local function assign(character, kind, npc)
	npc = npc or "Contact"
	local job = {identifier = "field_" .. kind .. "_easy", rewardKey = "job:" .. (#objects + now),
		progressionClaim = now, numberRec = 1, progress = 0, moneyReward = 100}
	check(ix.jobs.field.Assign(character, npc, job), "assignment selects existing point: " .. kind)
	character.jobs[npc] = copy(job)

	return job
end
local function update(client, character)
	now = now + 2
	PLUGIN:Think()
end

local client, character, inventory = actor()
local job = assign(character, "recovery")
check(objects[#objects].class == "prop_dynamic" and objects[#objects].invalid,
	"model bounds probe is removed after assignment")
check(not ix.jobs.field.CanComplete(character, job), "no cargo means no completion")
client:ixJobEvaluate(job.identifier)
check(not character.jobs.Contact.isCompleted, "generic completion triggers cannot finish field assignments")
client.position = Vector(-4000, 0, 0)
local count = #objects
update(client, character)
check(#objects == count, "recovery does not spawn while owner is distant")
client.position = ix.jobs.field.Unpack(job.fieldTask.point)
update(client, character)
local entity = objects[#objects]
check(#objects == count + 1, "recovery spawns when owner approaches")
local stranger = actor()
stranger.position = client.position
ix.jobs.field.Collect(stranger, entity)
check(#callbacks == 0, "another character cannot collect the task object")
map = "rp_waystation"
ix.jobs.field.Collect(client, entity)
check(#callbacks == 0, "wrong-map interaction cannot grant cargo")
map = "rp_marsh_cs"
inventory.full = true
ix.jobs.field.Collect(client, entity)
check(#callbacks == 0 and not entity.invalid, "full inventory leaves recovery available")
inventory.full = false
now = now + 2
character.overweight = true
ix.jobs.field.Collect(client, entity)
check(#callbacks == 0 and not entity.invalid, "overweight owner leaves recovery available")
character.overweight = false
now = now + 2
ix.jobs.field.Collect(client, entity)
client.position = Vector(-4000, 0, 0)
flush()
check(lastItem.removed and not entity.invalid, "moving away during item creation cannot grant cargo")
client.position = ix.jobs.field.Unpack(job.fieldTask.point)
now = now + 2
ix.jobs.field.Collect(client, entity)
ix.jobs.field.Collect(client, entity)
check(#callbacks == 1, "repeated collection has one in-flight item creation")
inventory.full = true
flush()
check(lastItem.removed and not entity.invalid, "inventory becoming full during creation consumes no objective")
inventory.full = false
now = now + 2
ix.jobs.field.Collect(client, entity)
character.overweight = true
flush()
check(lastItem.removed and not entity.invalid, "weight change during creation cannot grant cargo")
character.overweight = false
now = now + 2
ix.jobs.field.Collect(client, entity)
flush()
job = character.jobs.Contact
check(job.isCompleted and ix.jobs.field.CanComplete(character, job), "successful transfer completes the objective")
check(entity.invalid, "collected world object is removed")
local function completionNoticeCount()
	local count = 0
	for _, notice in ipairs(client.notices) do
		if notice:find("Task completed:", 1, true) then count = count + 1 end
	end

	return count
end
local completionNotices = completionNoticeCount()
check(completionNotices == 1, "field recovery announces task completion")
update(client, character)
check(completionNoticeCount() == completionNotices, "field updates do not repeat the completion notification")
check(lastItem:CanTransfer(nil, stranger:GetCharacter():GetInventory()) == false, "cargo blocks another inventory")
check(lastItem:CanTransfer(nil, nil) == false, "cargo cannot be dropped")
SERVER, CLIENT = false, true
LocalPlayer = function() return client end
check(lastItem:CanTransfer(inventory, nil) ~= false, "client can rearrange bound parcels inside the main inventory")
check(lastItem:CanTransfer(inventory, stranger:GetCharacter():GetInventory()) == false,
	"client still blocks parcel transfers out of the main inventory")
SERVER, CLIENT = true, false
check(lastItem:CanTransfer(inventory, nil) == false, "server still rejects nil-destination drops")
ix.item.instances = {[101] = lastItem}
local cargoEntity = {ixItemID = 101}
check(PLUGIN:CanPlayerTakeItem(stranger, cargoEntity) == false, "foreign character pickup is denied")
check(PLUGIN:CanPlayerTakeItem(client, cargoEntity) == nil, "owner pickup does not override other hooks")
ix.item.instances[102] = {}
check(PLUGIN:CanPlayerDropItem(client, 102) == nil, "ordinary persistent drops accept Helix's numeric item ID")
check(PLUGIN:CanPlayerDropItem(client, 101) == false, "numeric cargo IDs still block persistent drops")
check(PLUGIN:CanPlayerDropItem(client, 999) == nil, "a missing drop instance does not crash the hook")
check(PLUGIN:CanPlayerTakeItem(stranger, {ixItemID = 102}) == nil,
	"ordinary world-item pickup does not override other hooks")
check(PLUGIN:CanPlayerTakeItem(client, {ixItemID = 999}) == nil,
	"a missing pickup instance does not crash the hook")
check(PLUGIN:CanPlayerTakeItem({GetCharacter = function() end}, cargoEntity) == false,
	"cargo pickup requires a loaded character")
lastItem.data.fieldClaim = "another-job"
check(not ix.jobs.field.CanComplete(character, job), "cargo must match the exact active claim")
lastItem.data.fieldClaim = job.rewardKey
local saved = copy(job.fieldTask.point)
ix.jobs.field.settings.recovery.sources = {"gas"}
update(client, character)
check(character.jobs.Contact.fieldTask.point[1] == saved[1], "configuration edits do not reroll accepted assignments")
ix.jobs.field.settings.recovery.sources = {"packages", "rf"}
local earned = 0
ix.taskRewards.RecordCompletion = function() earned = earned + 1 end
ix.taskRewards.EarnOffer = function() end
client:ixJobComplete("Contact")
client:ixJobComplete("Contact")
check(character.money == 100 and earned == 1 and not next(inventory.items), "completion pays once and consumes cargo")

job = assign(character, "recovery")
client.position = ix.jobs.field.Unpack(job.fieldTask.point)
update(client, character)
entity = objects[#objects]
now = now + 2
ix.jobs.field.Collect(client, entity)
ix.taskRewards.RemoveJobOffer = function() end
client:ixJobRemove("Contact")
check(entity.invalid and not character.jobs.Contact, "abandonment removes the world object and active assignment")
flush()
check(lastItem.removed and not next(inventory.items), "abandoning during database callback cannot grant cargo")
job = assign(character, "recovery")
update(client, character)
entity = objects[#objects]
now = now + 2
ix.jobs.field.Collect(client, entity)
client.character = stranger:GetCharacter()
flush()
check(lastItem.removed, "character switch during callback cannot grant cargo")
client.character = character
character.jobs.Contact.fieldTask.stage = "carrying"
character.jobs.Contact.isCompleted = true
client:ixJobComplete("Contact")
check(character.money == 100, "saved completed flag without actual cargo cannot pay")
update(client, character)
check(not character.jobs.Contact.isCompleted, "lost cargo returns to the original recovery objective")
client.dead = true
update(client, character)
check(objects[#objects].invalid, "death removes ephemeral objects")
client.dead = false
update(client, character)
check(not objects[#objects].invalid, "returning character respawns the same objective")
entity = objects[#objects]
ix.jobs.field.Collect(client, entity)
now = now + 31
PLUGIN:Think()
ix.jobs.field.Collect(client, entity)
check(#callbacks == 2, "expired database requests can retry without abandoning the task")
flush()
check(character.jobs.Contact.isCompleted and #callbacks == 0, "late callback cannot duplicate a retried pickup")
local cargoCount = 0
for _ in pairs(inventory.items) do cargoCount = cargoCount + 1 end
check(cargoCount == 1, "only the current pickup request can grant cargo")
ix.jobs.field.Cleanup(character, character.jobs.Contact)
character.jobs.Contact = nil

job = assign(character, "sensor")
client.position = ix.jobs.field.Unpack(job.fieldTask.point)
count = #objects
update(client, character)
check(#objects == count, "sensor does not exist before deployment")
ix.jobs.field.Action(client, "Contact", "deploy")
entity = objects[#objects]
check(character.jobs.Contact.fieldTask.stage == "recording", "deploy starts persisted recording timer")
local readyAt = character.jobs.Contact.fieldTask.readyAt
client.position = client.position + Vector(600, 0, 0)
update(client, character)
client.position = ix.jobs.field.Unpack(character.jobs.Contact.fieldTask.point)
ix.jobs.field.Collect(client, entity)
check(#callbacks == 0, "departure alone cannot bypass recording time")
character.jobs.Contact.fieldTask.departed = false
now = now + 200
ix.jobs.field.Collect(client, entity)
check(#callbacks == 0, "waiting at the sensor without leaving cannot complete it")
client.position = client.position + Vector(600, 0, 0)
update(client, character)
check(character.jobs.Contact.fieldTask.departed, "leaving the site is persisted")
local sensorPoint = copy(character.jobs.Contact.fieldTask.point)
local savedPlayers = players
players = {stranger}
update(client, character)
check(entity.invalid, "disconnect removes the deployed world object")
players = savedPlayers
client.position = ix.jobs.field.Unpack(job.fieldTask.point)
update(client, character)
entity = objects[#objects]
check(character.jobs.Contact.fieldTask.readyAt == readyAt
	and character.jobs.Contact.fieldTask.point[1] == sensorPoint[1], "reconnect keeps the sensor site and deadline")
ix.jobs.field.Collect(client, entity)
flush()
check(character.jobs.Contact.isCompleted, "departed and finished sensor can be retrieved")
ix.jobs.field.Cleanup(character, character.jobs.Contact)
check(not next(inventory.items), "cleanup removes bound cargo")
character.jobs.Contact = nil

job = assign(character, "triangulation")
client.position = ix.jobs.field.Unpack(job.fieldTask.point)
count = #objects
update(client, character)
check(#objects == count, "hidden transmitter waits for sufficient readings")
check(not ix.jobs.field.CanRead(job.fieldTask, client.position, job.fieldTask),
	"coincident signal positions cannot save a bearing that prevents later readings")
client.position = Vector(0, 0, 0)
ix.jobs.field.Action(client, "Contact", "read")
check(#character.jobs.Contact.fieldTask.readings == 1, "first reading is saved")
local reading = character.jobs.Contact.fieldTask.readings[1]
check(reading.bearing ~= nil and reading[1] == client.position.x and reading[2] == client.position.y,
	"reading persists its origin and bearing")
local savedBearing = reading.bearing
check(ix.jobs.field.ReadingBearing({point = {0, 100, 0}}, reading) == savedBearing,
	"recorded bearing is used without recomputing the source")
now = now + 2
ix.jobs.field.Action(client, "Contact", "read")
check(#character.jobs.Contact.fieldTask.readings == 1, "same position cannot farm readings")
client.position = Vector(-1000, 0, 0)
now = now + 2
ix.jobs.field.Action(client, "Contact", "read")
check(#character.jobs.Contact.fieldTask.readings == 1, "collinear readings cannot solve the signal")
client.position = Vector(0, 1000, 0)
now = now + 2
ix.jobs.field.Action(client, "Contact", "read")
client.position = Vector(2000, 1000, 0)
now = now + 2
ix.jobs.field.Action(client, "Contact", "read")
check(#character.jobs.Contact.fieldTask.readings == 3 and markers > 0,
	"three separated bearings reveal the search site")
client.position = ix.jobs.field.Unpack(job.fieldTask.point)
update(client, character)
entity = objects[#objects]
check(#objects == count + 1, "solved transmitter spawns near assigned character")
now = now + 2
ix.jobs.field.Collect(client, entity)
flush()
check(character.jobs.Contact.isCompleted, "transmitter recovery completes objective")
ix.jobs.field.Cleanup(character, character.jobs.Contact)
character.jobs.Contact = nil

blocked = true
check(not ix.jobs.field.Assign(character, "Contact", {identifier = "field_recovery_easy"}),
	"blocked sites are not assigned locally")
blocked = false
ix.plugin.list = {}
check(not ix.jobs.field.IsAvailable(ix.jobs.list.field_sensor_easy), "disabled point providers suppress offers")
points()
ix.taskRewards.PrepareJob = function(_, _, active)
	active.rewardKey, active.progressionClaim = "job:accepted", now + 1
	return true
end
ix.taskRewards.SelectOffer = function() end
check(client:ixJobAdd("field_recovery_easy", "NewContact"), "normal acceptance path creates a field assignment")
check(character.jobs.NewContact.fieldTask and not character.jobs.NewContact.isCompleted,
	"acceptance saves field state alongside ordinary reward state")
ix.jobs.field.Cleanup(character, character.jobs.NewContact)
character.jobs.NewContact = nil

ix.plugin.list.hidestashspawner.stashspawnpoints[map][2] = {Vector(5000, 0, 0), "distant stash"}
check(
	ix.jobs.field.IsAvailable(ix.jobs.list.field_deadDrop_easy),
	"dead drops require a separated pair of existing points"
)
local sourcePoint, destination = ix.jobs.field.SelectRoute(ix.jobs.field.settings.deadDrop, map)
check(sourcePoint:DistToSqr(destination) >= ix.jobs.field.settings.deadDrop.minRouteDistance ^ 2,
	"route selection enforces minimum travel distance")
local originalDistance = ix.jobs.field.settings.deadDrop.minRouteDistance
ix.jobs.field.settings.deadDrop.minRouteDistance = 100000
check(not ix.jobs.field.IsAvailable(ix.jobs.list.field_deadDrop_easy), "impossible dead-drop routes are hidden")
ix.jobs.field.settings.deadDrop.minRouteDistance = originalDistance
job = assign(character, "deadDrop")
local diggingTool = {base = "base_hidestashers", quantity = 0}
function diggingTool:GetData(_, default) return default end
local hasTool = false
function inventory:GetItems()
	local items = {}
	for id, item in pairs(self.items) do items[id] = item end
	if hasTool then items.diggingTool = diggingTool end

	return items
end
local route = copy(job.fieldTask)
client.position = ix.jobs.field.Unpack(route.point)
update(client, character)
entity = ix.jobs.field.GetObject(character, character.jobs.Contact)
check(IsValid(entity) and entity.hidden and entity.notSolid, "parcel is hidden and non-solid at the saved pickup site")
ix.jobs.field.Collect(client, entity)
check(#callbacks == 0, "dead-drop pickup requires a digging tool")
now, hasTool = now + 2, true
ix.jobs.field.DigDeadDrop(client)
check(#callbacks == 0, "an exhausted digging tool cannot dig up a parcel")
diggingTool.quantity, now = 5, now + 2
ix.jobs.field.DigDeadDrop(client)
hasTool = false
flush()
check(not entity.invalid and not next(inventory.items), "tool loss during database work preserves the parcel")
now, hasTool = now + 2, true
ix.jobs.field.DigDeadDrop(client)
flush()
check(character.jobs.Contact.fieldTask.stage == "carrying" and not character.jobs.Contact.isCompleted,
	"parcel pickup does not complete the circuit")
local moneyBefore = character.money
client:ixJobComplete("Contact")
check(character.money == moneyBefore, "pickup alone cannot earn payment")
now = now + 2
ix.jobs.field.Action(client, "Contact", "status")
check(
	lastMarker:DistToSqr(ix.jobs.field.Unpack(route.destination)) == 0,
	"carried parcel directions show the destination"
)
now = now + 2
ix.jobs.field.Action(client, "Contact", "deliver")
check(ix.jobs.field.FindCargo(character, character.jobs.Contact), "delivery from the pickup site consumes nothing")
client.position = ix.jobs.field.Unpack(route.destination)
local parcel = ix.jobs.field.FindCargo(character, character.jobs.Contact)
inventory.items[parcel.id] = nil
now = now + 2
ix.jobs.field.Action(client, "Contact", "deliver")
check(character.jobs.Contact.fieldTask.stage == "carrying", "delivery requires the matching parcel")
inventory.items[parcel.id] = parcel
local originalRemove = parcel.Remove
parcel.Remove = function() return false end
now = now + 2
ix.jobs.field.Action(client, "Contact", "deliver")
check(not character.jobs.Contact.isCompleted, "failed parcel removal cannot complete delivery")
parcel.Remove = originalRemove
hasTool = false
now = now + 2
ix.jobs.field.Action(client, "Contact", "deliver")
check(not character.jobs.Contact.isCompleted and not parcel.removed, "burial also requires a digging tool")
now, hasTool = now + 2, true
ix.jobs.field.Action(client, "Contact", "deliver")
check(character.jobs.Contact.fieldTask.stage == "delivered" and character.jobs.Contact.isCompleted
	and not next(inventory.items), "delivery consumes cargo and saves completion")
now = now + 2
ix.jobs.field.Action(client, "Contact", "deliver")
update(client, character)
check(character.jobs.Contact.fieldTask.stage == "delivered", "completed delivery survives updates without cargo")
client:ixJobComplete("Contact")
client:ixJobComplete("Contact")
check(character.money == moneyBefore + 100, "dead-drop completion pays exactly once")
job = assign(character, "deadDrop")
client.position = ix.jobs.field.Unpack(job.fieldTask.point)
update(client, character)
ix.jobs.field.DigDeadDrop(client)
flush()
ix.jobs.field.FindCargo(character, character.jobs.Contact):Remove()
update(client, character)
check(character.jobs.Contact.fieldTask.stage == "search"
	and character.jobs.Contact.fieldTask.destination[1] == job.fieldTask.destination[1],
	"lost parcel restores the same saved circuit")
ix.jobs.field.Cleanup(character, character.jobs.Contact)
character.jobs.Contact = nil

do
	local immediateAction = ix.util.PlayerPerformBlackScreenAction
	local finishDig
	ix.util.PlayerPerformBlackScreenAction = function(_, _, duration, callback)
		check(duration == 8, "digging takes eight seconds")
		finishDig = callback
	end
	job = assign(character, "deadDrop")
	client.position = ix.jobs.field.Unpack(job.fieldTask.point)
	update(client, character)
	entity = ix.jobs.field.GetObject(character, character.jobs.Contact)
	now = now + 2
	ix.jobs.field.Collect(client, entity)
	check(#callbacks == 0, "Use cannot collect a hidden parcel even with a usable tool")
	ix.jobs.field.DigDeadDrop(client, diggingTool)
	check(#callbacks == 0 and character.jobs.Contact.fieldTask.stage == "search",
		"starting a dig does not grant cargo before the action finishes")
	client.position = client.position + Vector(5000, 0, 0)
	finishDig()
	check(#callbacks == 0 and IsValid(entity), "moving away during digging preserves the hidden pickup")
	client.position = ix.jobs.field.Unpack(job.fieldTask.point)
	ix.jobs.field.DigDeadDrop(client, diggingTool)
	client.character = stranger:GetCharacter()
	finishDig()
	check(#callbacks == 0 and IsValid(entity), "character changes during digging cannot collect old cargo")
	client.character = character
	ix.jobs.field.DigDeadDrop(client, diggingTool)
	finishDig()
	flush()
	check(character.jobs.Contact.fieldTask.stage == "carrying" and diggingTool.quantity == 5,
		"finishing a valid dig grants bound cargo without consuming the tool")
	client.position = ix.jobs.field.Unpack(job.fieldTask.destination)
	now = now + 2
	local carried = ix.jobs.field.FindCargo(character, character.jobs.Contact)
	carried.player, carried.invID = client, inventory:GetID()
	check(cargoBase.functions.Assignment.OnCanRun(carried) and cargoBase.functions.BuryParcel.OnCanRun(carried),
		"the carried parcel exposes directions and burial in its inventory menu")
	check(cargoBase.functions.BuryParcel.OnRun(carried) == false,
		"the burial action keeps the parcel while the dig is pending")
	check(not character.jobs.Contact.isCompleted, "burial waits for its digging action")
	hasTool = false
	finishDig()
	check(not character.jobs.Contact.isCompleted, "losing the tool during burial prevents completion")
	hasTool = true
	ix.jobs.field.Cleanup(character, character.jobs.Contact)
	character.jobs.Contact = nil
	ix.util.PlayerPerformBlackScreenAction = immediateAction
end

check(
	not ix.jobs.field.IsAvailable(ix.jobs.list.field_defence_easy),
	"defence is hidden without the population manager"
)
local populationBlocked, spawnBlocked, checkedQueued, enforcedRegistration = false, false, false, false
local placementBlocked, placedPosition, placementOrigin, graphMissing = false
local placementOffset = Vector(64, 0, 2)
local researchComponent = 14
local registered = {}
ix.eventController = {
	eventdefs = {
		swampDogs = {difficulty = {"swamps_outside_easy"}, entities = {{"npc_mutant_dog", 2}}},
		swampRodents = {difficulty = {"swamps_outside_hard"}, entities = {{"npc_mutant_rodent", 4}}},
		swampSnork = {difficulty = {"swamps_building"}, entities = {{"npc_mutant_snork", 1}}},
		phantom = {difficulty = {"swamps_outside_hard"}, entities = {{"npc_mutant_psydog_phantom", 1}}},
		pripyatGiants = {difficulty = {"pripyat_outside_hard"}, entities = {{"npc_mutant_pseudogiant_slow", 1}}},
		pripyatChimera = {difficulty = {"pripyat_outside_hard"}, entities = {{"npc_mutant_chimera", 1}}},
	},
	GetSpawnNodes = function()
		if graphMissing then return end
		local anchor = client:GetPos()
		local approach = anchor + Vector(1000, 0, 0)
		return {anchor, approach}, {[anchor] = researchComponent, [approach] = researchComponent}
	end,
	GetSpawnLocation = function(_, position, radius, _, usable, component)
		check(component == researchComponent, "research placement requires the sampler's graph component")
		placementOrigin = position
		if placementBlocked then return end
		local offset = radius and Vector(0, radius <= 768 and 500 or 700, 0) or placementOffset
		placedPosition = position + offset

		if usable(placedPosition) then return placedPosition end
	end,
	UpdateCombatSchedule = function(_, npc)
		npc.destination = npc.cotzCombatObjective:GetPos()
	end,
	ClearCombatEnemy = function(_, npc) npc:SetEnemy(nil) end,
	CreateCombatPack = function(_, origin, isolated) return {origin = origin, isolated = isolated} end,
	CanSpawnMutant = function(_, _, includeQueued)
		checkedQueued = includeQueued
		return not populationBlocked
	end,
	RegisterMutant = function(_, npc, enforceLimit)
		enforcedRegistration = enforceLimit
		registered[#registered + 1] = npc
	end,
	HasPlayerNear = function(_, position, range)
		if spawnBlocked then return true end
		for _, player in ipairs(players) do
			if player:Alive() and player:GetPos():DistToSqr(position) <= range ^ 2 then return true end
		end
		return false
	end,
}
check(ix.jobs.field.IsAvailable(ix.jobs.list.field_defence_easy), "defence uses existing sites and attack points")
local defenceRows = ix.plugin.list.eventcontroller.eventpoints[map]
ix.plugin.list.eventcontroller.eventpoints[map] = {
	{Vector(1000, 0, 0), "Building", "swamps_building"},
	{Vector(2000, 0, 0), "Underground", "swamps_underground"},
}
check(not ix.jobs.field.IsAvailable(ix.jobs.list.field_defence_easy), "indoor-only points hide defence offers")
ix.plugin.list.eventcontroller.eventpoints[map] = defenceRows
local originalDefenceSettings = copy(ix.jobs.field.settings.defence)
do
	local settings = originalDefenceSettings
	check(settings.mutantWeights.npc_mutant_pseudogiant_slow
		> settings.mutantWeights.npc_mutant_dog, "research threat costs reflect relative danger")
	check(settings.threatBudgets.rp_marsh_cs == 600 and settings.threatBudgets.rp_garbage_cotz == 800
		and settings.threatBudgets.rp_waystation == 1000 and settings.threatBudgets.rp_pripyat_remaster == 1200,
		"each map has its own defence budget")
	for waveCount = 2, 5 do
		settings.waveCount = waveCount
		for _ = 1, 20 do
			local state = {map = map}
			check(ix.jobs.field.AssignDefence(state, settings, 1, approaches), "roll a budgeted defence")
			local totalWeight, classes = 0, {}
			check(#state.defence.waves == waveCount, "the roster retains the configured wave count")
			for _, wave in ipairs(state.defence.waves) do
				check(#wave > 0, "every wave has at least one attacker")
				for _, class in ipairs(wave) do
					check(class == "npc_mutant_dog" or class == "npc_mutant_rodent",
						"the roster requires a matching natural spawn point and excludes summon-only classes")
					totalWeight = totalWeight + settings.mutantWeights[class]
					classes[class] = true
				end
			end
			check(totalWeight <= 600 and totalWeight + settings.mutantWeights.npc_mutant_rodent > 600,
				"Swamps waves share a budget of 600 and spend it until no attacker fits")
			local firstClass = next(classes)
			check(firstClass and next(classes, firstClass), "the encounter uses multiple mutant classes")
		end
	end
	settings.waveCount = nil

	local destinationMap = "rp_pripyat_remaster"
	local destinationRows = {
		{Vector(1000, 0, 0), "District", "pripyat_outside_hard"},
		{Vector(4000, 0, 0), "District", "pripyat_outside_hard"},
	}
	ix.plugin.list.firsttimesetup = {map_presets = {[destinationMap] = {
		plugindata = {eventcontroller = destinationRows},
	}}}
	local definition = ix.jobs.list.field_defence_hard
	definition.fieldSettings = {mutantWeights = {npc_mutant_pseudogiant_slow = 400, npc_mutant_chimera = 0,
		npc_mutant_dog = 65}, waveCount = 3}
	local destinationJob = {identifier = "field_defence_hard", rewardKey = "destination-defence"}
	check(ix.jobs.field.IsAvailable(definition) and ix.jobs.field.Assign(character, "Contact", destinationJob),
		"a remote assignment uses its destination's preset spawn tags and the configured costs")
	check(destinationJob.fieldTask.map == destinationMap, "the research assignment saves its destination map")
	check(#destinationJob.fieldTask.defence.waves == 3, "Pripyat can spend all 1200 points across three waves")
	for _, wave in ipairs(destinationJob.fieldTask.defence.waves) do
		check(#wave == 1 and wave[1] == "npc_mutant_pseudogiant_slow",
			"the destination roster excludes disabled classes and mutants from the current map")
	end
	definition.fieldSettings.waveCount = 4
	check(not ix.jobs.field.IsAvailable(definition), "a roster that cannot fill its waves hides the offer")
	definition.fieldSettings.waveCount = 3
	ix.plugin.list.eventcontroller.eventpoints[destinationMap] = {}
	check(not ix.jobs.field.IsAvailable(definition), "saved spawn points take precedence over the preset roster")
	ix.plugin.list.eventcontroller.eventpoints[destinationMap] = nil
	ix.plugin.list.firsttimesetup = nil
	definition.fieldSettings = nil

	defenceRows[3] = {Vector(1000, 100, 0), "Building", "swamps_building"}
	local roster = ix.jobs.field.GetDefenceRoster(settings, map, 1)
	check(#roster == 3, "indoor natural spawns are eligible even though sampler sites must be outside")
	defenceRows[3] = nil
end
ix.jobs.field.settings.defence.duration, ix.jobs.field.settings.defence.waveInterval = 4, 0
local function livingAttackers()
	local result = {}
	for _, npc in ipairs(registered) do
		if IsValid(npc) and npc:Health() > 0 then result[#result + 1] = npc end
	end
	return result
end
dofile(base .. "sv_listeners.lua")
local function killWave()
	for _, npc in ipairs(livingAttackers()) do
		npc:SetHealth(0)
		local world = {IsPlayer = function() return false end}
		PLUGIN:OnNPCKilled(npc, world)
		PLUGIN:OnNPCKilled(npc, world)
	end
end
job = assign(character, "defence")
job.fieldTask.defence.waves = {{"npc_mutant_dog", "npc_mutant_skeleton"}, {"npc_mutant_pseudodog"}}
character.jobs.Contact = copy(job)
client.position = Vector(-4000, 0, 0)
now = now + 2
ix.jobs.field.Action(client, "Contact", "start")
check(character.jobs.Contact.fieldTask.stage == "deploy", "research cannot start remotely")
client.position = ix.jobs.field.Unpack(job.fieldTask.point)
populationBlocked = true
now = now + 2
ix.jobs.field.Action(client, "Contact", "start")
check(character.jobs.Contact.fieldTask.stage == "deploy", "population cap blocks research startup")
populationBlocked = false
graphMissing = true
now = now + 2
ix.jobs.field.Action(client, "Contact", "start")
check(character.jobs.Contact.fieldTask.stage == "deploy", "research cannot start without a connected sampler approach")
graphMissing = false
now = now + 2
ix.jobs.field.Action(client, "Contact", "start")
entity = ix.jobs.field.GetObject(character, character.jobs.Contact)
check(IsValid(entity) and character.jobs.Contact.fieldTask.stage == "defending", "starting research creates a sampler")
local originalEncounterLimit = ix.jobs.field.maxDefences
ix.jobs.field.maxDefences = 1
local otherCharacter = stranger:GetCharacter()
assign(otherCharacter, "defence")
stranger.position = ix.jobs.field.Unpack(otherCharacter.jobs.Contact.fieldTask.point)
ix.jobs.field.Action(stranger, "Contact", "start")
check(otherCharacter.jobs.Contact.fieldTask.stage == "deploy", "concurrent encounter limit includes newly started research")
ix.jobs.field.Cleanup(otherCharacter, otherCharacter.jobs.Contact)
otherCharacter.jobs.Contact = nil
ix.jobs.field.maxDefences = originalEncounterLimit
count = #objects
now = now + 2
ix.jobs.field.Action(client, "Contact", "start")
check(#objects == count, "repeated startup cannot create another encounter")
now = now + 2
ix.jobs.field.Collect(client, entity)
check(#callbacks == 0, "unfinished research cannot be collected")
spawnBlocked = true
update(client, character)
check(#livingAttackers() == 0, "attackers do not spawn on nearby players")
spawnBlocked = false
populationBlocked = true
update(client, character)
check(#livingAttackers() == 0 and character.jobs.Contact.fieldTask.defence.completedWaves == 0,
	"capacity-limited waves cannot be silently completed")
populationBlocked = false
placementBlocked = true
update(client, character)
check(#livingAttackers() == 0 and character.jobs.Contact.fieldTask.defence.completedWaves == 0,
	"unsafe encounter placement keeps research attackers pending")
placementBlocked = false
update(client, character)
check(#livingAttackers() == 2, "research attackers respect the shared per-tick spawn budget")
check(checkedQueued and enforcedRegistration, "attacker creation checks queued capacity and enforces registration limits")
local attackingNPC = livingAttackers()[1]
check(attackingNPC:GetPos():DistToSqr(placedPosition) == 0
	and placementOrigin:DistToSqr(ix.jobs.field.Unpack(job.fieldTask.defence.spawnPoints[1])) == 0,
	"research uses encounter placement around its saved approaches")
check(not attackingNPC.droppedToFloor, "validated placement is not moved again by DropToFloor")
check(not attackingNPC:GetEnemy() and attackingNPC.cotzCombatObjective == entity
	and attackingNPC.cotzCombatObjectiveRadius == job.fieldTask.defence.threatRadius
	and attackingNPC.destination == entity:GetPos(),
	"attackers initially advance on the sampler without player targets")
character.jobs.Contact.fieldTask.defence.defendDistance = 768
local attemptAtSite = character.jobs.Contact.fieldTask.defence.attemptSeconds
client.position = ix.jobs.field.Unpack(job.fieldTask.point) + Vector(2048, 0, 0)
update(client, character)
check(IsValid(entity) and #livingAttackers() == 2
	and character.jobs.Contact.fieldTask.defence.attemptSeconds > attemptAtSite
	and character.jobs.Contact.fieldTask.defence.defendDistance == 2048,
	"legacy assignments allow defending at the widened 2048-unit boundary without resetting attackers")
character.jobs.Contact.fieldTask.defence.defendDistance = 3072
update(client, character)
check(character.jobs.Contact.fieldTask.defence.defendDistance == 3072,
	"radius migration preserves customized saved defence distances")
character.jobs.Contact.fieldTask.defence.defendDistance = 2048
client.position = ix.jobs.field.Unpack(job.fieldTask.point)
local center = entity:GetPos()
local otherAttacker = livingAttackers()[2]
local originalAttackerPosition = attackingNPC:GetPos()
attackingNPC:SetEnemy(client)
update(client, character)
attackingNPC.position = center + Vector(2200, 0, 0)
attackingNPC:SetHealth(70)
attackingNPC.cotzNavigationRetreat = {}
attackingNPC.busy = true
update(client, character)
check(attackingNPC:GetPos():DistToSqr(center) > 2048 ^ 2, "recovery waits for an active attack")
attackingNPC.busy, aiDisabled = false, true
update(client, character)
check(attackingNPC:GetPos():DistToSqr(center) > 2048 ^ 2, "disabled AI does not relocate outside attackers")
aiDisabled = false
local registeredBeforeRecovery = #registered
update(client, character)
check(attackingNPC:GetPos():DistToSqr(center) == 500 ^ 2 and attackingNPC:Health() == 70
	and attackingNPC.stopped and not attackingNPC:GetEnemy() and not attackingNPC.cotzNavigationRetreat
	and #registered == registeredBeforeRecovery and character.jobs.Contact.fieldTask.defence.completedWaves == 0,
	"an escaped attacker returns on the same entity without healing or crediting the wave")
clipBoundary = center.x + 800
otherAttacker.position = center + Vector(2500, 0, 0)
update(client, character)
check(otherAttacker:GetPos():DistToSqr(center) == 2500 ^ 2,
	"an inbound attacker can follow a long or indirect node route before engaging")
clipBoundary = nil
attackingNPC.position, attackingNPC.hidden = originalAttackerPosition, true
update(client, character)
for _ = 1, 4 do update(client, character) end
check(attackingNPC:GetPos() == originalAttackerPosition, "briefly blocked movement is given time to resolve")
placementBlocked = true
for _ = 1, 2 do update(client, character) end
check(attackingNPC:GetPos() == originalAttackerPosition and not attackingNPC.invalid,
	"stalled attackers wait when all recovery positions are blocked")
placementBlocked = false
for _ = 1, 2 do update(client, character) end
check(attackingNPC:GetPos():DistToSqr(center) == 500 ^ 2 and attackingNPC:Health() == 70,
	"a stalled attacker gets a fresh approach once safe placement is available")
attackingNPC.hidden = false
local health = entity:Health()
ix.jobs.field.DefenceDamage(
	entity,
	{GetAttacker = function() return stranger end, GetDamage = function() return 999 end}
)
check(entity:Health() == health, "unrelated players cannot damage another character's sampler")
ix.jobs.field.DefenceDamage(
	entity,
	{GetAttacker = function() return attackingNPC end, GetDamage = function() return 10 end}
)
check(entity:Health() == health - 10, "encounter attackers can damage their sampler")
attackingNPC.position, attackingNPC.hidden = entity:GetPos(), true
update(client, character)
health = character.jobs.Contact.fieldTask.defence.health
attackingNPC.hidden = false
update(client, character)
check(character.jobs.Contact.fieldTask.defence.health < health, "visible nearby mutants disrupt the sampler")
health = character.jobs.Contact.fieldTask.defence.health
attackingNPC:SetEnemy(client)
update(client, character)
check(character.jobs.Contact.fieldTask.defence.health == health,
	"attackers fighting a player stop disrupting the sampler")
attackingNPC:SetEnemy(nil)
update(client, character)
check(character.jobs.Contact.fieldTask.defence.health < health,
	"losing the combat target resumes sampler disruption")
check(character.jobs.Contact.fieldTask.stage == "defending", "elapsed recording time cannot bypass uncleared waves")
attackingNPC:Remove()
placementOffset = Vector(4500, 0, 2)
update(client, character)
check(#livingAttackers() == 2 and character.jobs.Contact.fieldTask.defence.completedWaves == 0,
	"removed attackers are replaced rather than counted as kills")
check(registered[#registered]:GetPos():DistToSqr(center) == 700 ^ 2,
	"a spawn outside the original range falls back to another connected node in that range")
placementOffset = Vector(64, 0, 2)
ix.jobs.field.DefenceKilled(attackingNPC)
update(client, character)
check(character.jobs.Contact.fieldTask.defence.completedWaves == 0,
	"late death events from replaced attackers cannot credit their replacements")
local harvested = livingAttackers()[1]
harvested:SetHealth(0)
local survivingClass = livingAttackers()[1]:GetClass()
local world = {IsPlayer = function() return false end}
PLUGIN:OnNPCKilled(harvested, world)
local savedKills = copy(character.jobs.Contact.fieldTask.defence.waveKills)
PLUGIN:OnNPCKilled(harvested, world)
check(savedKills and #savedKills == 2 and savedKills[1] ~= savedKills[2]
	and character.jobs.Contact.fieldTask.defence.waveKills[1] == savedKills[1]
	and character.jobs.Contact.fieldTask.defence.waveKills[2] == savedKills[2],
	"partial-wave kills are saved immediately and duplicate death events cannot change progress")
for pause = 1, 2 do
	client.position = ix.jobs.field.Unpack(job.fieldTask.point) + Vector(2049, 0, 0)
	update(client, character)
	check(#livingAttackers() == 0, "moving beyond 2048 units cleans up surviving attackers")
	if pause == 1 then
		-- Recreate the encounter module from saved job data, as after a server restart.
		character.jobs = copy(character.jobs)
		dofile(base .. "sv_fielddefence.lua")
	end
	local registeredBeforeResume = #registered
	client.position = ix.jobs.field.Unpack(job.fieldTask.point)
	update(client, character)
	check(#registered == registeredBeforeResume + 1 and #livingAttackers() == 1
		and livingAttackers()[1]:GetClass() == survivingClass
		and character.jobs.Contact.fieldTask.defence.completedWaves == 0,
		"resuming a mixed wave cannot respawn its harvested species, including after reload")
end
entity = ix.jobs.field.GetObject(character, character.jobs.Contact)
killWave()
client.position = ix.jobs.field.Unpack(job.fieldTask.point) + Vector(2049, 0, 0)
update(client, character)
local registeredBeforeClear = #registered
client.position = ix.jobs.field.Unpack(job.fieldTask.point)
update(client, character)
check(character.jobs.Contact.fieldTask.defence.completedWaves == 1 and #registered == registeredBeforeClear
	and not character.jobs.Contact.fieldTask.defence.waveKills,
	"leaving after the last kill preserves the cleared wave and resets kill tracking for the next wave")
update(client, character)
check(#livingAttackers() == 1, "next wave uses its saved composition")
entity = ix.jobs.field.GetObject(character, character.jobs.Contact)
local checkpoint = copy(character.jobs.Contact.fieldTask)
client.position = client.position + Vector(2049, 0, 0)
update(client, character)
check(entity.invalid and #livingAttackers() == 0, "leaving the defence area cleans up sampler and attackers")
check(character.jobs.Contact.fieldTask.defence.completedWaves == checkpoint.defence.completedWaves,
	"interruption preserves completed waves")
local activePlayers = players
players = {stranger}
now = now + 120
PLUGIN:Think()
players = activePlayers
client.position = ix.jobs.field.Unpack(job.fieldTask.point)
update(client, character)
entity = ix.jobs.field.GetObject(character, character.jobs.Contact)
check(character.jobs.Contact.fieldTask.defence.guardedSeconds == checkpoint.defence.guardedSeconds,
	"offline time cannot advance defended recording")
check(#livingAttackers() == 1 and character.jobs.Contact.fieldTask.defence.completedWaves == 1,
	"returning restores the surviving attacker in the unfinished wave")
killWave()
update(client, character)
check(character.jobs.Contact.fieldTask.stage == "ready" and not character.jobs.Contact.isCompleted,
	"clearing all waves and recording prepares results without paying")
now = now + 2
ix.jobs.field.Collect(client, entity)
flush()
check(character.jobs.Contact.isCompleted and ix.jobs.field.CanComplete(character, character.jobs.Contact),
	"defender must retrieve the results before completing research")
moneyBefore = character.money
client:ixJobComplete("Contact")
client:ixJobComplete("Contact")
check(character.money == moneyBefore + 100, "research pays once through ordinary job completion")

ix.jobs.field.settings.defence.duration, ix.jobs.field.settings.defence.samplerHealth = 90, 1
job = assign(character, "defence")
job.fieldTask.defence.waves = {{"npc_mutant_boar"}, {"npc_mutant_dog", "npc_mutant_pseudodog"}}
character.jobs.Contact = copy(job)
client.position = ix.jobs.field.Unpack(job.fieldTask.point)
now = now + 2
ix.jobs.field.Action(client, "Contact", "start")
entity = ix.jobs.field.GetObject(character, character.jobs.Contact)
update(client, character)
killWave()
update(client, character)
local waveCheckpoint = character.jobs.Contact.fieldTask.defence.guardedSeconds
check(character.jobs.Contact.fieldTask.defence.attemptSeconds == 0 and waveCheckpoint > 0,
	"clearing a wave saves recording progress and starts a new wave timer")
update(client, character)
local killedBeforeDisconnect = livingAttackers()[1]
killedBeforeDisconnect:SetHealth(0)
PLUGIN:OnNPCKilled(killedBeforeDisconnect, world)
local guardedBeforeDisconnect = character.jobs.Contact.fieldTask.defence.guardedSeconds
activePlayers = players
players = {stranger}
update(client, character)
now = now + 120
PLUGIN:Think()
players = activePlayers
update(client, character)
entity = ix.jobs.field.GetObject(character, character.jobs.Contact)
check(character.jobs.Contact.fieldTask.defence.guardedSeconds == guardedBeforeDisconnect
	and guardedBeforeDisconnect < character.jobs.Contact.fieldTask.defence.duration,
	"unfinished recording cannot advance while the defender is disconnected")
for _, npc in ipairs(livingAttackers()) do npc.position = entity:GetPos() end
update(client, character)
local failedDefence = character.jobs.Contact.fieldTask.defence
check(character.jobs.Contact.fieldTask.stage == "deploy" and entity.invalid and #livingAttackers() == 0,
	"sampler destruction fails the attempt and removes its attackers")
check(failedDefence.completedWaves == 1 and failedDefence.guardedSeconds == waveCheckpoint
	and failedDefence.guardedSeconds < guardedBeforeDisconnect and not failedDefence.waveKills,
	"failure rolls back only recording and kills from the failed wave")
check(character.money == moneyBefore + 100, "failed defence grants no payment")
character.jobs = copy(character.jobs)
now = now + 2
ix.jobs.field.Action(client, "Contact", "start")
check(character.jobs.Contact.fieldTask.stage == "deploy", "failed attempts enforce a persistent retry delay")
now = now + ix.jobs.field.settings.defence.retryDelay
ix.jobs.field.Action(client, "Contact", "start")
local retriedDefence = character.jobs.Contact.fieldTask.defence
check(character.jobs.Contact.fieldTask.stage == "defending"
	and character.jobs.Contact.fieldTask.point[1] == job.fieldTask.point[1]
	and retriedDefence.completedWaves == 1 and retriedDefence.guardedSeconds == waveCheckpoint
	and retriedDefence.health == retriedDefence.maxHealth and not retriedDefence.waveKills,
	"retry after a reload retains the checkpoint and restores sampler health")
update(client, character)
check(#livingAttackers() == 2 and livingAttackers()[1]:GetClass() == "npc_mutant_dog"
	and livingAttackers()[2]:GetClass() == "npc_mutant_pseudodog", "retry respawns only the saved second wave")
local timedDefence = character.jobs.Contact.fieldTask.defence
timedDefence.attemptSeconds = timedDefence.attemptTimeout - 1
update(client, character)
check(character.jobs.Contact.fieldTask.stage == "deploy" and #livingAttackers() == 0
	and character.jobs.Contact.fieldTask.defence.completedWaves == 1
	and character.jobs.Contact.fieldTask.defence.guardedSeconds == waveCheckpoint,
	"a wave timeout retains the same checkpoint as sampler destruction")
now = now + timedDefence.retryDelay
ix.jobs.field.Action(client, "Contact", "start")
update(client, character)
character.data.lastTaskAbandon = 0
client:ixJobRemove("Contact")
check(not character.jobs.Contact and #livingAttackers() == 0, "abandonment removes the entire defence encounter")
ix.jobs.field.settings.defence = originalDefenceSettings
job = assign(character, "defence")
client.position = ix.jobs.field.Unpack(job.fieldTask.point)
now = now + 2
ix.jobs.field.Action(client, "Contact", "start")
update(client, character)
local activePopulation = ix.eventController
ix.eventController = nil
update(client, character)
check(#livingAttackers() == 0 and character.jobs.Contact.fieldTask.stage == "defending",
	"population-manager removal pauses research without losing its assignment")
ix.eventController = activePopulation
update(client, character)
entity = ix.jobs.field.GetObject(character, character.jobs.Contact)
check(#livingAttackers() > 0, "restoring population management resumes the interrupted wave")

Angle = function(...) return {...} end
ITEM = {}
dofile("gamemodes/ix_cotz/plugins/townnpcs/items/jobcargo/sh_town_quest_notebook.lua")
ix.item.list.town_quest_notebook = setmetatable(ITEM, {__index = cargoBase})
local courierClient, courier, courierInventory = actor()
local courierDefinition = {
	name = "Recover the landing log",
	fieldType = "recovery", fieldMap = map, fieldCargo = "town_quest_notebook",
	fieldCargoDescription = "A water-stained maintenance log with a torn cover.",
	fieldCargoName = "Landing maintenance log", fieldRecipient = "Ledger", fieldRecipientMap = "rp_waystation",
	desc = "Recover the landing log and deliver it to Ledger.", moneyReward = 0, repReward = 0,
}
ix.jobs.list.courier_test = courierDefinition
local courierJob = {identifier = "courier_test", rewardKey = "job:courier", progressionClaim = now,
	numberRec = 1, progress = 0, moneyReward = 0}
check(ix.jobs.field.Assign(courier, "Ballast", courierJob), "custom cargo gets a usable assigned recovery site")
courier.jobs.Ballast = copy(courierJob)
check(courierJob.fieldTask.cargo == "town_quest_notebook"
	and courierJob.fieldTask.recipient == "Ledger", "cargo and recipient are saved on acceptance")
courierDefinition.fieldCargoDescription = "Changed description"
courierDefinition.fieldCargoName = "Changed name"
courierDefinition.fieldCargo, courierDefinition.fieldRecipient = "job_recovery_case", "Changed recipient"
check(courierJob.fieldTask.cargo == "town_quest_notebook" and courierJob.fieldTask.recipient == "Ledger",
	"definition edits cannot rewrite an accepted commission")
check(ix.jobs.getFormattedDesc(courierJob):find("deliver it to Ledger", 1, true),
	"accepted commissions retain their description snapshot")
local oldAssignment = copy(courierJob)
oldAssignment.fieldTask.description, oldAssignment.fieldTask.recipient = nil, nil
check(not ix.jobs.getFormattedDesc(oldAssignment):find("Ledger", 1, true),
	"older saved recoveries do not inherit a newly authored recipient")
courierClient.position = ix.jobs.field.Unpack(courierJob.fieldTask.point)
update(courierClient, courier)
local courierObject = ix.jobs.field.GetObject(courier, courierJob)
check(courierObject.model == ix.item.list.town_quest_notebook.model,
	"the world object uses the commission's custom cargo model")
check(courierObject["cotz/jobsystem/cargo-name"] == "Landing maintenance log",
	"world cargo displays the commission-specific name")
courierInventory.full = true
ix.jobs.field.Collect(courierClient, courierObject)
flush()
check(not ix.jobs.field.FindCargo(courier, courierJob), "full inventories leave custom cargo recoverable at its site")
courierInventory.full = false
now = now + 2
ix.jobs.field.Collect(courierClient, courierObject)
flush()
local deliveredCargo = ix.jobs.field.FindCargo(courier, courierJob)
check(courierJob.fieldTask.cargoDescription == "A water-stained maintenance log with a torn cover."
	and deliveredCargo:GetData("fieldDescription") == courierJob.fieldTask.cargoDescription,
	"recovered cargo retains the accepted description after definition changes")
check(deliveredCargo and deliveredCargo:GetName() == "Landing maintenance log",
	"collected cargo carries its commission-specific inventory name")
check(deliveredCargo:GetDescription():find("Deliver this to Ledger", 1, true),
	"cargo descriptions name the receiving contact")
deliveredCargo:SetData("fieldDescription", "An annotated service log.")
local cargoBackground = "\n\n" .. deliveredCargo.longdesc
check(deliveredCargo:GetDescription() == "An annotated service log." .. cargoBackground .. "\nDeliver this to Ledger."
	and deliveredCargo:GetName() == "Landing maintenance log", "description overrides preserve name and destination")
deliveredCargo:SetData("fieldName", nil)
check(deliveredCargo:GetName() == deliveredCargo.name, "clearing the name restores the concrete default")
deliveredCargo:SetData("fieldDescription", nil)
check(deliveredCargo:GetDescription() == deliveredCargo.description .. cargoBackground .. "\nDeliver this to Ledger.",
	"clearing the description restores the concrete default and keeps instructions")
deliveredCargo:SetData("fieldRecipient", nil)
check(deliveredCargo:GetDescription() == deliveredCargo.description
	.. cargoBackground .. "\nReturn this to the contact who issued your assignment.",
	"unaddressed cargo keeps return instructions")
local parcel = setmetatable({data = {}}, {__index = ix.item.list.job_dead_drop_parcel})
parcel.GetData, parcel.SetData = deliveredCargo.GetData, deliveredCargo.SetData
local parcelInstruction = "\nUse Show assignment on this parcel to find the destination, then Bury parcel with digging tool."
local parcelBackground = "\n\n" .. parcel.longdesc
check(parcel:GetDescription() == parcel.description .. parcelBackground .. parcelInstruction,
	"dead-drop default keeps background and PDA instructions")
parcel:SetData("fieldDescription", "A parcel wrapped in oilcloth.")
check(parcel:GetDescription() == "A parcel wrapped in oilcloth." .. parcelBackground .. parcelInstruction,
	"dead-drop description override keeps PDA instructions")
parcel:SetData("fieldDescription", nil)
check(parcel:GetDescription() == parcel.description .. parcelBackground .. parcelInstruction,
	"dead-drop description can be cleared")
check(not courier.jobs.Ballast.isCompleted and not ix.jobs.field.CanComplete(courier, courier.jobs.Ballast),
	"collecting a delivery item does not complete its commission")
courierClient:ixJobComplete("Ballast")
check(courier.jobs.Ballast ~= nil, "issuer cannot complete a commission before the recipient receives cargo")
update(courierClient, courier)
check(not courier.jobs.Ballast.isCompleted, "periodic recovery updates cannot bypass the recipient")
local recipient = {name = "Ledger", position = courierClient.position}
function recipient:GetDisplayName() return self.name end
function recipient:GetPos() return self.position end
local previousTown = ix.townNPCs
ix.townNPCs = {CanInteract = function(_, actor, target)
	return IsValid(target) and not target.denied and actor:GetPos():DistToSqr(target:GetPos()) <= 128 ^ 2
end}
map = "rp_waystation"
check(not ix.jobs.field.DeliverToContact(courierClient, recipient, "Ballast", "job:expired"),
	"stale delivery claims are rejected")
recipient.name = "Carbon"
check(not ix.jobs.field.DeliverToContact(courierClient, recipient, "Ballast", courierJob.rewardKey),
	"another contact cannot receive the consignment")
recipient.name, recipient.denied = "Ledger", true
check(not ix.jobs.field.DeliverToContact(courierClient, recipient, "Ballast", courierJob.rewardKey),
	"recipient access checks apply to delivery")
recipient.denied, recipient.position = false, courierClient.position + Vector(1000, 0, 0)
check(not ix.jobs.field.DeliverToContact(courierClient, recipient, "Ballast", courierJob.rewardKey),
	"remote recipient hand-ins are rejected")
recipient.position = courierClient.position
map = "rp_marsh_cs"
check(not ix.jobs.field.DeliverToContact(courierClient, recipient, "Ballast", courierJob.rewardKey),
	"the saved recipient map is enforced")
map = "rp_waystation"
check(not ix.jobs.field.DeliverToContact(stranger, recipient, "Ballast", courierJob.rewardKey),
	"another character cannot deliver this consignment")
local removeCargo = deliveredCargo.Remove
deliveredCargo.Remove = function() return false end
check(not ix.jobs.field.DeliverToContact(courierClient, recipient, "Ballast", courierJob.rewardKey)
	and courier.jobs.Ballast.fieldTask.stage == "carrying", "failed removal grants no delivery credit")
deliveredCargo.Remove = removeCargo
courier.jobs.Ballast.fieldTask.recipientMap = "previous-home-map"
ix.townNPCs.byName = {Ledger = {map = "rp_waystation"}}
check(ix.jobs.field.GetRecipientMap(courier.jobs.Ballast.fieldTask) == "rp_waystation"
	and courier.jobs.Ballast.fieldTask.recipientMap == "previous-home-map",
	"a relocated town recipient resolves its current home without rewriting the saved assignment")
check(ix.jobs.field.DeliverToContact(courierClient, recipient, "Ballast", courierJob.rewardKey),
	"the named recipient accepts and consumes the matching cargo")
check(deliveredCargo.removed and courier.jobs.Ballast.fieldTask.stage == "delivered"
	and courier.jobs.Ballast.isCompleted, "recipient receipt is saved before returning to the issuer")
check(not ix.jobs.field.DeliverToContact(courierClient, recipient, "Ballast", courierJob.rewardKey),
	"repeated delivery cannot consume or credit twice")
local receipt = copy(courier.jobs.Ballast)
check(
	ix.jobs.field.CanComplete(courier, receipt),
	"a restored delivered assignment completes without carrying consumed cargo"
)
map = courierJob.fieldTask.map
update(courierClient, courier)
check(not ix.jobs.field.GetObject(courier, courierJob), "delivered cargo cannot respawn at the original site")
ix.townNPCs = previousTown

-- Cross-map routes do not compare unrelated map coordinate systems.
local routeClient, routeCharacter, routeInventory = actor()
function routeInventory:GetItems()
	local items = {}
	for id, item in pairs(self.items) do items[id] = item end
	items.diggingTool = diggingTool

	return items
end
local pickupMap, destinationMap = "cross-map-pickup", "cross-map-destination"
ix.plugin.list.hidestashspawner.stashspawnpoints[pickupMap] = {{Vector(1000, 0, 0), "Test event area"}}
ix.plugin.list.hidestashspawner.stashspawnpoints[destinationMap] = {{Vector(1000, 0, 0), "Test event area"}}
ix.jobs.list.crossMapDrop = {name = "Cross-map drop", fieldType = "deadDrop", fieldMap = pickupMap,
	destinationMap = destinationMap, tier = 2}
local routeJob = {identifier = "crossMapDrop", rewardKey = "cross-map:1", numberRec = 1,
	progress = 0, progressionClaim = 99999}
check(ix.jobs.field.Assign(routeCharacter, "Contact", routeJob), "cross-map endpoints can share coordinates")
check(routeJob.fieldTask.map == pickupMap and routeJob.fieldTask.destinationMap == destinationMap,
	"both route maps are snapshotted")
routeCharacter.jobs.Contact = copy(routeJob)
map, routeClient.position = pickupMap, Vector(1000, 0, 0)
update(routeClient, routeCharacter)
local routeObject = ix.jobs.field.GetObject(routeCharacter, routeJob)
ix.jobs.field.DigDeadDrop(routeClient)
flush()
check(routeCharacter.jobs.Contact.fieldTask.stage == "carrying", "parcel pickup works on the saved source map")
now = now + 2
ix.jobs.field.Action(routeClient, "Contact", "deliver")
check(not routeCharacter.jobs.Contact.isCompleted, "same coordinates on the pickup map cannot deliver remotely")
map = destinationMap
now = now + 2
ix.jobs.field.Action(routeClient, "Contact", "deliver")
check(routeCharacter.jobs.Contact.isCompleted and routeCharacter.jobs.Contact.fieldTask.stage == "delivered",
	"parcel delivers on the saved destination map")
local sensorClient, sensorCharacter = actor()
map = "rp_marsh_cs"
ix.jobs.list.sensor900 = {fieldType = "sensor", fieldMap = map, fieldSettings = {recordSeconds = 900}}
local sensorJob = {identifier = "sensor900", rewardKey = "sensor:900", numberRec = 1, progress = 0}
check(ix.jobs.field.Assign(sensorCharacter, "Contact", sensorJob), "sensor accepts per-assignment settings")
sensorCharacter.jobs.Contact = sensorJob
sensorClient.position = ix.jobs.field.Unpack(sensorJob.fieldTask.point)
now = now + 2
ix.jobs.field.Action(sensorClient, "Contact", "deploy")
check(ix.jobs.field.GetObject(sensorCharacter, sensorCharacter.jobs.Contact).model
	== "models/lostsignalproject/items/quest/scanner_anomaly.mdl", "sensor uses the requested scanner model")
check(ix.jobs.field.GetObjectModel({kind = "sensor", cargo = "town_quest_notebook"})
	== "models/lostsignalproject/items/quest/scanner_anomaly.mdl", "custom commission sensors use the scanner too")
local savedReadyAt = sensorCharacter.jobs.Contact.fieldTask.readyAt
check(savedReadyAt == now + 900, "new sensor stores a fifteen-minute real-time deadline")
now = now + 901
map = "another-map"
update(sensorClient, sensorCharacter)
check(sensorCharacter.jobs.Contact.fieldTask.readyAt == savedReadyAt and os.time() >= savedReadyAt,
	"deadline survives travel and continues passing without local simulation")

PLUGIN:OnUnload()
check(entity.invalid and #livingAttackers() == 0, "plugin unload removes field objects and owned attackers")
local markerCount = markers
now = now + 2
ix.jobs.field.Action(client, "Contact", "status")
check(markers == markerCount, "retained network callbacks cannot operate after plugin unload")
-- Recovery retains saved clues and sites, adding a narrowing marker only near the search area.
map = "rp_marsh_cs"
points()
local recovery = {kind = "recovery", map = map, point = {1000, 0, 0}, searchRadius = 384,
	cargo = "job_recovery_case", stage = "search"}
check(ix.jobs.field.EnsureRecoveryClue(recovery) and recovery.whereabouts:find("Test event area", 1, true),
	"existing saved recovery sites acquire a named event clue")
check(recovery.point[1] == 1000 and not ix.jobs.field.EnsureRecoveryClue(recovery),
	"clue resolution neither moves the accepted site nor resaves a resolved clue")
local remoteClue = ix.jobs.field.RecoveryClue(Vector(8000, 0, 0), map, 384)
check(remoteClue:find("north", 1, true) and remoteClue:find("metres", 1, true),
	"distant sites describe a compass offset from a named area")
local missing = copy(recovery)
missing.whereabouts = nil
ix.plugin.list.eventcontroller.eventpoints[map] = {}
check(not ix.jobs.field.EnsureRecoveryClue(missing) and missing.point[1] == 1000,
	"temporarily missing providers leave accepted recovery state intact")
check(not ix.jobs.field.IsAvailable(ix.jobs.list.field_recovery_easy),
	"new recovery offers require named location clues")
points()
local named = ix.plugin.list.eventcontroller.eventpoints[map][1]
named[2] = "50% Yard"
local textJob = {identifier = "field_recovery_easy", numberRec = 1, rewardKey = "recovery-clue",
	fieldTask = copy(missing)}
ix.jobs.field.EnsureRecoveryClue(textJob.fieldTask)
check(ix.jobs.getFormattedDesc(textJob):find("50% Yard", 1, true),
	"literal percent signs in event area names are safe in the PDA")
local previousMarkers = markers
local recoveryClient, recoveryOwner = actor()
recoveryOwner.jobs.Clue = textJob
recoveryClient.position = Vector(-3097, 0, 0)
ix.jobs.field.Status(recoveryClient, "Clue", textJob)
check(markers == previousMarkers, "distant recovery status provides the clue without a world marker")
recoveryClient.position = Vector(0, 0, 0)
ix.jobs.field.Status(recoveryClient, "Clue", textJob)
check(markers == previousMarkers + 1 and lastNetwork == "cotz/jobsystem/recovery-marker"
	and lastRecipient == recoveryClient and networkStrings[1] == "Clue"
	and networkStrings[2] == textJob.rewardKey, "nearby recovery status marks only the requesting owner's claim")
local target = ix.jobs.field.Unpack(recovery.point)
local farCentre, farRadius = ix.jobs.field.GetRecoverySearchArea(recovery, target + Vector(4096, 0, 0))
local midCentre, midRadius = ix.jobs.field.GetRecoverySearchArea(recovery, target + Vector(2048, 0, 0))
local nearCentre, nearRadius = ix.jobs.field.GetRecoverySearchArea(recovery, target)
check(farRadius == 1536 and midRadius == 768 and nearRadius == 256,
	"recovery search radius narrows with object distance and retains a small approximate area")
check(farCentre:DistToSqr(target) <= farRadius ^ 2 and midCentre:DistToSqr(target) <= midRadius ^ 2
	and nearCentre:DistToSqr(target) > 0 and nearCentre:DistToSqr(target) <= nearRadius ^ 2,
	"old assignments without search centres keep the object within an offset approximate area")
recovery.search = {1192, 192, 0}
local savedCentre = ix.jobs.field.GetRecoverySearchArea(recovery, target + Vector(4096, 0, 0))
local savedOffset = savedCentre - target
check(math.abs(savedOffset.x - savedOffset.y) < 0.01 and savedOffset.x > 0
	and recovery.search[1] == 1192 and recovery.search[2] == 192 and recovery.point[1] == 1000,
	"recovery marker preserves the saved search direction without changing saved sites or search centres")
for _, offset in ipairs({{0, 0, 0}, {1, 0, 0}, {192, 192, 0}, {5000, -2000, 0}}) do
	local spreadState = copy(recovery)
	spreadState.search = ix.jobs.field.Pack(target + ix.jobs.field.Unpack(offset))
	for _, distance in ipairs({0, 128, 1024, 4096}) do
		local viewer = target + Vector(distance, 0, 0)
		local centre, radius = ix.jobs.field.GetRecoverySearchArea(spreadState, viewer)
		local separationSquared = centre:DistToSqr(target)
		check(separationSquared >= (radius * 0.7) ^ 2 and separationSquared <= (radius * 0.8) ^ 2,
			"search markers stay well away from the object while containing it, even with coincident saved centres")
		local repeatedCentre = ix.jobs.field.GetRecoverySearchArea(spreadState, viewer)
		check(repeatedCentre:DistToSqr(centre) == 0,
			"refreshing a recovery marker keeps its direction stable instead of rerolling the offset")
	end
end
check(not ix.jobs.field.GetRecoverySearchArea(recovery, target + Vector(4097, 0, 0)),
	"recovery marker is unavailable beyond the activation distance")
map = "another-map"
ix.jobs.field.Status(recoveryClient, "Clue", textJob)
check(markers == previousMarkers + 1 and not ix.jobs.field.GetRecoverySearchArea(recovery, target),
	"wrong-map recovery status creates no marker")
map = recovery.map
recovery.stage, textJob.fieldTask.stage = "carrying", "carrying"
ix.jobs.field.Status(recoveryClient, "Clue", textJob)
check(markers == previousMarkers + 1 and not ix.jobs.field.GetRecoverySearchArea(recovery, target),
	"collected equipment no longer produces a search marker")
print("PASS: " .. checks .. " field task checks")
