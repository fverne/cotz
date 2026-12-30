-- Run from the addon root: luatex --luaonly tests/character_save_spec.lua
-- Covers the trimmed database copies of progression and vendor stock, and changed-column character saves.
local context = dofile("tests/helpers/townnpcs.lua")
local copy = context.fixture.copy
local checks = 0
local function check(value, message)
	checks = checks + 1
	assert(value, message)
end

local function sortedKeys(value)
	local keys = {}
	for key in pairs(value) do keys[#keys + 1] = key end
	table.sort(keys, function(first, second) return tostring(first) < tostring(second) end)

	return keys
end

local function encode(value)
	if type(value) ~= "table" then return type(value) == "string" and '"' .. value .. '"' or tostring(value) end
	local parts = {}
	for _, key in ipairs(sortedKeys(value)) do parts[#parts + 1] = '"' .. tostring(key) .. '":' .. encode(value[key]) end

	return "{" .. table.concat(parts, ",") .. "}"
end

-- Everything players, vendors and later requests can observe about a character's progression.
local function observe(character)
	local result = {}
	for id, definition in pairs(ix.progression.definitions) do
		local state = {active = ix.progression.IsActive(character, id), done = ix.progression.IsCompleted(character, id),
			value = ix.progression.GetProgressionValue(character, id)}
		if state.active then
			state.text = ix.progression.BuildDeliveryResponse(definition, definition.keyNpc, nil, character)
			for item, amount in pairs(ix.progression.GetRequirements(character, id)) do
				state[item] = {amount = amount, label = ix.progression.GetRequirementLabel(id, item, character),
					supplied = ix.progression.GetComplexProgressionValue(character, id)[item]}
				for _, choice in ipairs(ix.progression.GetRequirementChoices(id, item, character)) do
					state[item][choice] = ix.progression.GetRequirementUnitSize(id, choice, character)
						.. "/" .. ix.progression.GetRequirementKey(id, choice, character)
				end
			end
		end
		result[id] = state
	end

	return encode(result)
end

local function restore(character)
	local restored = context.fixture.character()
	restored.data = copy(character.data)
	restored.vars.progression = copy(ix.progression.GetSavedRecord(character:GetProgression(), character))

	return restored
end

local function fulfil(character, id)
	for item, amount in pairs(ix.progression.GetRequirements(character, id)) do
		if ix.progression.IsActive(character, id) then
			ix.progression.AccrueTurnInRewards(character, id, 2.5, 100, item)
			ix.progression.AddComplexProgressionValue(character, id, {item, amount})
			local choice = ix.progression.GetRequirementChoices(id, item, character)[1]
			ix.progression.AddComplexProgressionValue(character, id, {choice, amount})
		end
	end
end

local character = context.fixture.character()
ix.townNPCs:InitializeTownCharacter(character)
check(observe(restore(character)) == observe(character), "a new character's requests survive a save")

-- A few contacts keep this quick; every contact shares the same delivery and storage code.
local walked = {["old-timer"] = true, haggler = true, atlas = true}
local completed, highest, history = 0, 0, 0
for round = 1, 12 do
	local before = completed
	for _, id in ipairs(sortedKeys(ix.progression.definitions)) do
		local definition = ix.progression.definitions[id]
		if walked[definition.townContact] and ix.progression.IsActive(character, id) then
			if definition.requirementSlots and not definition.hideoutLevel then
				fulfil(character, id)
			else
				ix.progression.SetCompleted(character, id)
			end
			if ix.progression.IsCompleted(character, id) then completed = completed + 1 end
		end
	end
	if round % 6 == 1 or completed == before then
		local restored = restore(character)
		check(observe(restored) == observe(character), "requests, labels and unlocks survive round " .. round)
		local money, lines = restored.money, encode(ix.progression.GetSavedRecord(restored:GetProgression()))
		ix.townNPCs:InitializeTownCharacter(restored)
		check(restored.money == money and (restored.reputation or 0) == 0, "loading never pays a settled request again")
		check(encode(ix.progression.GetSavedRecord(restored:GetProgression())) == lines or restored.saves > 0,
			"loading only changes a record it then saves")
		check(observe(restored) == observe(character), "loading neither rerolls nor reopens requests")
		highest = math.max(highest, #lines)
		history = #encode(character:GetProgression())
	end
	if completed == before then break end
end
check(completed > 30, "the walk completes several branches, completed " .. completed)
check(highest * 2 < history, "the saved record is a fraction of the live history")
print(string.format("completed %d requests: %d bytes live, %d bytes saved at most", completed, history, highest))

-- Partial deliveries, unpaid credit, thresholds and queued rewards are still owed after a save.
local record = {lines = {
	unpaid = {completed = true, rewardCredit = {money = 9}, requirements = {a = 1}, complexData = {a = 1}},
	counter = {completed = true, completionRewardsPaid = true, value = 3, hasfuncrun = {["3"] = true},
		benefitsClaimed = {completion = true}, rewardCredit = {money = 1}, active = false},
	partial = {active = true, value = 0, hasfuncrun = {}, requirements = {a = 4}, complexData = {a = 1},
		rewardCredit = {money = 7}, selections = {{item = "a", pool = "gone", name = "Old label", mode = "any",
			choices = {"a", "b"}, unitSizes = {a = 1, b = 3}}}},
	computerDelivery_main = {completed = true, requirements = {a = 1}, selections = {{item = "a"}}},
	taskRewardClaims = {pendingRewards = {{item = "a", token = "t"}}, rewardSerial = 4},
}, rewardGroups = {computerDelivery_main = {rewardCredit = {money = 3}}}}
local original = encode(record)
local saved = ix.progression.GetSavedRecord(record)
check(encode(record) == original, "building the saved copy leaves the live record alone")
check(encode(saved.lines.unpaid) == '{"completed":true,"rewardCredit":{"money":9}}', "unpaid credit stays saved")
check(encode(saved.lines.counter) == '{"benefitsClaimed":{"completion":true},"completed":true,'
	.. '"completionRewardsPaid":true,"hasfuncrun":{"3":true},"value":3}', "claim guards and counters stay saved")
check(saved.lines.partial.complexData.a == 1 and saved.lines.partial.rewardCredit.money == 7
	and saved.lines.partial.selections[1].name == "Old label" and saved.lines.partial.selections[1].unitSizes.b == 3
	and saved.lines.partial.selections[1].unitSizes.a == nil, "open requests keep credit, names and batch sizes")
check(saved.lines.computerDelivery_main.selections[1].item == "a", "grouped stages keep their shared selections")
check(encode(saved.lines.taskRewardClaims) == encode(record.lines.taskRewardClaims)
	and encode(saved.rewardGroups) == encode(record.rewardGroups), "queued rewards and group credit stay saved")

-- Rolls nobody has seen are drawn again; discovered or partly supplied ones are fixed.
local newcomer = context.fixture.character()
ix.townNPCs:InitializeTownCharacter(newcomer)
ix.progression.DiscoverTopics(newcomer, "'Haggler'")
local function openRolls(record)
	local seen, unseen = 0, 0
	for id, line in pairs(record.lines) do
		if line.requirements and ix.progression.definitions[id].townContact then
			if ix.progression.definitions[id].keyNpc == "'Haggler'" then seen = seen + 1 else unseen = unseen + 1 end
		end
	end

	return seen, unseen
end
local liveSeen, liveUnseen = openRolls(newcomer:GetProgression())
local savedSeen, savedUnseen = openRolls(ix.progression.GetSavedRecord(newcomer:GetProgression(), newcomer))
check(liveSeen > 0 and savedSeen == liveSeen, "discovered requests are saved")
check(liveUnseen > 20 and savedUnseen == 0, "undiscovered requests are not saved")
local supplied
for _, id in ipairs(sortedKeys(newcomer.vars.progression.lines)) do
	local line = newcomer.vars.progression.lines[id]
	local definition = ix.progression.definitions[id]
	if line.requirements and definition.townContact and definition.keyNpc ~= "'Haggler'" then supplied = id break end
end
newcomer.vars.progression.lines[supplied].complexData = {example = 1}
_, savedUnseen = openRolls(ix.progression.GetSavedRecord(newcomer:GetProgression(), newcomer))
check(savedUnseen == 1, "a request with a contribution is saved even before discovery")
local returning = restore(newcomer)
ix.progression.InitializeCharacterProgression(returning)
local again, redrawn = openRolls(returning:GetProgression())
check(again == liveSeen and redrawn == liveUnseen, "unseen requests are assigned again on load")

-- Completed topics are forgotten once another topic remembers the same contact.
local talker, contact = context.fixture.character(), ix.townNPCs.contacts.haggler
ix.townNPCs:InitializeTownCharacter(talker)
ix.progression.DiscoverTopics(talker, contact.name)
local topics = sortedKeys(talker:GetData("knownProgressionTopics"))
check(#topics > 0, "talking to a contact records its topics")
ix.progression.SetCompleted(talker, topics[1])
ix.progression.DiscoverTopics(talker, contact.name)
local known = talker:GetData("knownProgressionTopics")
check(not known[topics[1]] and next(known), "a completed topic is dropped while others remain")
check(ix.townNPCs:HasMetContact(talker, contact), "the contact is still known")
known[topics[1]] = true
for id in pairs(known) do
	talker.vars.progression.lines[id] = {completed = true, completionRewardsPaid = true}
end
local saves = talker.saves
ix.progression.definitions, original = setmetatable({}, {__index = ix.progression.definitions}), ix.progression.definitions
ix.progression.DiscoverTopics(talker, contact.name)
ix.progression.definitions = original
check(#sortedKeys(talker:GetData("knownProgressionTopics")) == 1 and talker.saves == saves + 1
	and ix.townNPCs:HasMetContact(talker, contact), "a finished contact keeps one topic")

-- Vendor stock.
dofile("gamemodes/ix_cotz/plugins/vendor_adv/libs/sh_stockstorage.lua")
local stock = ix.vendorStock.GetSavedStock({map = {
	full = {count = 3, maximum = 3, updated = 50, fraction = 0}, reloaded = {maximum = 4},
	low = {count = 1, maximum = 3, updated = 60, fraction = 0}, credit = {count = 0, maximum = 2, updated = 70, fraction = 0.4},
	legacy = {count = 2, updated = 80},
}})
check(encode(stock.map) == '{"credit":{"count":0,"fraction":0.4,"maximum":2,"updated":70},"full":{"maximum":3},'
	.. '"legacy":{"count":2,"updated":80},"low":{"count":1,"maximum":3,"updated":60},"reloaded":{"maximum":4}}',
	"full shelves save their maximum; others keep their refill timer and credit")

-- Changed-column saves.
local queries, events = {}, {}
util = util or {}
util.TableToJSON = encode
hook.Run = function(event) events[event] = (events[event] or 0) + 1 return events.result end
mysql = {Update = function(_, name)
	local query = {name = name, values = {}}
	function query:Update(field, value) self.values[field] = value end
	function query:Where(_, id) self.id = id end
	function query:Callback(callback) self.callback = callback end
	function query:Execute() queries[#queries + 1] = self end

	return query
end}
ix.char.vars = {
	money = {field = "money"}, squad = {field = "squad_id", bSaveLoadInitialOnly = true}, player = {},
	data = {field = "data"}, progression = {field = "progression", GetSaveData = ix.progression.GetSavedRecord},
}
ix.meta.character.Sync = function() end
dofile("gamemodes/ix_cotz/schema/meta/sv_character.lua")
local owner = setmetatable({data = {}, vars = {money = 5, squad = "s", player = 1, data = {hunger = 1},
	progression = {lines = {a = {active = true, value = 0}}}}}, {__index = ix.meta.character})
owner.GetID = function() return 9 end
local function save(callback)
	owner:Save(callback)

	return queries[#queries]
end
local first = save()
check(first.id == 9 and first.values.money == "5" and first.values.data and not first.values.squad_id
	and first.values.progression == '{"lines":{"a":{"active":true}}}', "the first save writes every trimmed column")
check(save().values.progression, "unconfirmed columns are written again")
first.callback()
check(save().values.progression, "an older confirmation cannot vouch for a newer write")
queries[#queries].callback()
local called = false
local unchanged = save(function() called = true end)
check(not unchanged.values.progression and not unchanged.values.data and unchanged.values.money == "5",
	"unchanged tables are skipped and scalars are still written")
unchanged.callback()
check(called and events.CharacterPostSave == 3, "callbacks and hooks run for reduced saves")
owner.vars.data.hunger = 2
local changed = save()
check(changed.values.data == '{"hunger":2}' and not changed.values.progression, "only the changed table is written")
owner.vars.data.hunger = 1
local reverted = save()
check(reverted.values.data == '{"hunger":1}', "reverting during a pending write still reaches the database")
changed.callback()
reverted.callback()
check(not save().values.data, "the newest confirmed value is remembered")
local count = #queries
events.result = false
owner:Save()
events.result = nil
owner.isBot = true
owner:Save()
check(#queries == count, "vetoed and bot saves write nothing")
print("character saves: " .. checks .. " checks passed")
