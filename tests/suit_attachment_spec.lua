local root = "gamemodes/ix_cotz/schema/"

local function loadChunk(path, start, ending)
	local file = assert(io.open(root .. path))
	local source = file:read("*a")
	file:close()
	local first = assert(source:find(start, 1, true))
	local last = assert(source:find(ending, first, true)) + #ending - 1
	local chunk = source:sub(first, last):gsub("!=", "~="):gsub("!", "not "):gsub("continue", "break")
	assert(load(chunk, "@" .. path))()
end

function table.Copy(source)
	local copy = {}
	for key, value in pairs(source) do
		copy[key] = type(value) == "table" and table.Copy(value) or value
	end

	return copy
end

math.Clamp = function(value, minimum, maximum) return math.max(minimum, math.min(maximum, value)) end
math.Round = function(value) return math.floor(value + 0.5) end
IsValid = function(value) return type(value) == "table" end
L = function(value) return value end
AngleRand = function() return {} end
local now = 0
CurTime = function() return now end
ix = {item = {}, weight = {Update = function() end}}
include = function(path) return dofile("lua/" .. path) end
dofile(root .. "libs/sh_weapontables.lua")

local items = {}
local inventory = {GetID = function() return 1 end, GetItems = function() return items end}
local character = {GetInventory = function() return inventory end}
local client = {
	GetCharacter = function() return character end,
	Notify = function() end,
	RecalculateResistances = function() end,
	GetItemDropPos = function() return {} end,
}
local returned
function inventory:Add(id, _, data)
	if self.full then return false end
	returned = {id = id, data = data}

	return 1, 1, self:GetID()
end
ix.item.SpawnTemporary = function(id, _, _, data) returned = {id = id, data = data, dropped = true} end

local function newItem(base, id, fields, data)
	fields.invID, fields.player = inventory:GetID(), client
	function fields:GetData(key, default)
		if data[key] == nil then return default end

		return data[key]
	end
	function fields:SetData(key, value) data[key] = value end
	function fields:GetID() return id end
	items[id] = setmetatable(fields, {__index = base})

	return fields
end

ITEM = {functions = {}}
loadChunk("items/base/sh_suitattachments.lua", "local function getInstallInventory(", "\n}")
local attachmentBase = ITEM
ITEM = {functions = {}}
local suitPath = "items/base/sh_suit.lua"
loadChunk(suitPath, "function ITEM:GetMiscSlotLimit(", "\nend")
loadChunk(suitPath, "function ITEM:GetCarryInc(", "\nend")
loadChunk(suitPath, "local function getDetachOptions(", "\n}")
loadChunk(suitPath, "function ITEM:getBR(", "\nend")
local suit = newItem(ITEM, 1, {
	name = "Suit",
	isBodyArmor = true,
	br = 0,
	exteriorSlots = 2,
	extraSlots = 2,
	carryinc = 5,
}, {attachments = {exteriorSlots = {"hide_boar"}, extraSlots = {"hide_sprig"}}, carryinc = 23})

local function hide(id, attachName, effectiveness)
	return newItem(attachmentBase, id, {name = attachName, attachName = attachName}, {
		hideEffectiveness = effectiveness,
	})
end

local boar = hide(2, "hide_boar", 30)
local sprig = hide(3, "hide_sprig", 25)
local install = attachmentBase.functions.use
local detach = suit.functions.detach
assert(not install.OnRun(boar, {99}), "install rejects a missing target")
now = 1
assert(install.OnRun(boar, {1}), "rolled hide installs normally")
assert(not install.OnRun(sprig, {1}), "installs are rate-limited")
assert(math.abs(suit:getBR() - (1 - 0.08 * 20 / 75) * 0.968) < 0.000001,
	"duplicate hides scale independently on the suit")
local options = detach.multiOptions(suit)
assert(#options == 3, "all three attachments can be selected")
local legacy, rolled
for _, option in ipairs(options) do
	if option.data[3] == "hide_boar" then
		if option.data[4] == 20 then legacy = option else rolled = option end
	end
end
assert(rolled and legacy and rolled.data[4] == 30, "detach options distinguish effectiveness")
inventory.full = true
assert(detach.OnRun(suit, rolled.data) == false, "detaching keeps the suit")
assert(returned.id == "hide_boar" and returned.dropped and returned.data.hideEffectiveness == 30,
	"full inventory drops the selected hide with its effectiveness")
returned = nil
detach.OnRun(suit, rolled.data)
assert(not returned, "stale selection cannot detach another hide")
inventory.full = false
detach.OnRun(suit, legacy.data)
assert(returned.id == "hide_boar" and returned.data.hideEffectiveness == 20, "legacy hide detaches at 20%")

assert(math.abs(suit:GetCarryInc() - 9.8) < 0.000001, "legacy sprig scales its saved carry bonus")
now = 2
assert(install.OnRun(sprig, {1}) and math.abs(suit:GetCarryInc() - 15.8) < 0.000001,
	"legacy and rolled sprig bonuses scale independently")
for _, option in ipairs(detach.multiOptions(suit)) do
	if option.data[4] == 20 then detach.OnRun(suit, option.data) end
end
assert(suit:GetCarryInc() == 11 and returned.data.hideEffectiveness == 20, "legacy detach clears its stored full bonus")
detach.OnRun(suit, detach.multiOptions(suit)[1].data)
assert(suit:GetCarryInc() == 5 and returned.data.hideEffectiveness == 25, "detaching removes the same carry bonus")
print("Suit attachment checks passed")
