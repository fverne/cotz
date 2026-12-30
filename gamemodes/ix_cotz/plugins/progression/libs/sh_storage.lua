ix.progression = ix.progression or {}

-- A completed request is never reopened, so its rolled items and contributions have no later reader.
local COMPLETED_FIELDS = {
	active = true, requirements = true, selections = true, complexData = true,
	requirementPolicy = true, requirementModesVersion = true, requirementConversions = true,
}
-- Unpaid credit stays saved until completionRewardsPaid is set.
local PAID_FIELDS = {rewardCredit = true, rewardsPaid = true}
-- Readers supply these defaults, so an empty table carries no information.
local OPTIONAL_TABLES = {complexData = true, hasfuncrun = true, requirementConversions = true}

-- Town requests only become visible once their topic is discovered. Until then, a roll without any
-- contribution can simply be drawn again on the next load.
local ROLL_FIELDS = {
	requirements = true, selections = true, requirementPolicy = true, requirementModesVersion = true,
}

local function isUnseenRoll(definition, line, isKnown)
	return definition and definition.townContact and not isKnown and not line.completed
		and not line.rewardCredit and next(line.complexData or {}) == nil
		and next(line.requirementConversions or {}) == nil
end

local function getSavedSelection(selection)
	local result = {}
	for key, value in pairs(selection) do result[key] = value end

	local pool = (ix.progression.itemPools or {})[selection.pool]
	if pool and pool.name == selection.name then result.name = nil end

	if selection.unitSizes then
		local sizes = {}
		for itemID, size in pairs(selection.unitSizes) do
			if size ~= 1 then sizes[itemID] = size end
		end
		result.unitSizes = next(sizes) and sizes or nil
	end

	return result
end

local function getSavedLine(progressionID, line, known)
	local definition = (ix.progression.definitions or {})[progressionID]
	-- Grouped stages reuse the selections of their completed siblings.
	local settled = line.completed and not (definition and definition.milestoneGroup)
	local unseen = known and isUnseenRoll(definition, line, known[progressionID])
	local result = {}

	for key, value in pairs(line) do
		local redundant = settled and (COMPLETED_FIELDS[key] or line.completionRewardsPaid and PAID_FIELDS[key])
			or unseen and ROLL_FIELDS[key]
			or OPTIONAL_TABLES[key] and next(value) == nil
			or key == "value" and value == 0

		if not redundant then result[key] = value end
	end

	if result.selections then
		result.selections = {}
		for index, selection in pairs(line.selections) do
			result.selections[index] = getSavedSelection(selection)
		end
	end

	return result
end

-- Builds the database copy of a record without changing the live one. The character supplies its
-- discovered topics; without one, every open request is kept.
function ix.progression.GetSavedRecord(record, character)
	local known = character and character:GetData("knownProgressionTopics", {})
	local result = {}
	for key, value in pairs(record) do result[key] = value end

	result.lines = {}
	for progressionID, line in pairs(record.lines) do
		local savedLine = getSavedLine(progressionID, line, known)
		if next(savedLine) then result.lines[progressionID] = savedLine end
	end

	return result
end

ix.char.RegisterVar("progression", {
	field = "progression",
	fieldType = "cotzMediumText",
	default = {lines = {}},
	isLocal = true,
	bNoDisplay = true,
	GetSaveData = ix.progression.GetSavedRecord,
	OnSet = function(character, value)
		local oldValue = character.vars.progression
		character.vars.progression = value

		if IsValid(character.player) then
			ix.characterNetwork.SendVar(character, "progression", value, character.player)
		end

		hook.Run("CharacterVarChanged", character, "progression", oldValue, value)
	end,
})

local function validateCharacter(character)
	assert(
		getmetatable(character) == ix.meta.character,
		"Progression storage requires an explicit Helix character"
	)
end

local function newRecord()
	return {lines = {}}
end

local function validateRecord(record)
	assert(
		istable(record) and istable(record.lines),
		"Invalid character progression record"
	)
end

local function readRecord(character)
	validateCharacter(character)

	local record = character:GetProgression()

	if record == nil then
		return newRecord()
	end

	validateRecord(record)

	return record
end

-- Return snapshots: callers must explicitly commit changes through the setter.
function ix.progression.GetCharacterProgression(character)
	return table.Copy(readRecord(character))
end

-- Frequent eligibility checks only need to copy one line, not the whole record.
function ix.progression.GetCharacterProgressionLine(character, progressionID)
	return table.Copy(readRecord(character).lines[progressionID] or {})
end

if SERVER then
	function ix.progression.SetCharacterProgression(character, record)
		validateCharacter(character)
		validateRecord(record)
		character:SetProgression(table.Copy(record))
	end

	function ix.progression.InitializeCharacterProgression(character)
		validateCharacter(character)

		if character.vars.progression == nil then
			ix.progression.SetCharacterProgression(character, newRecord())
		else
			validateRecord(character:GetProgression())
		end
		local record = ix.progression.GetCharacterProgression(character)
		local changed = false
		for _, line in pairs(record.lines) do
			if line.claiming then
				line.claiming = nil
				changed = true
			end
		end
		if changed then
			ix.progression.SetCharacterProgression(character, record)
			character:Save()
		end
		ix.progression.AssignActiveRequirements(character)
	end
end
