local function copy(source)
	local result = {}
	for key, value in pairs(source) do result[key] = value end
	return result
end

table.Copy = copy
function table.HasValue(values, wanted)
	for _, value in pairs(values) do
		if value == wanted then return true end
	end
	return false
end

function IsValid(value) return type(value) == "table" end
function istable(value) return type(value) == "table" end
function isnumber(value) return type(value) == "number" end
function Material() end

local attached
local target = {id = 2, name = "Test rifle", class = "test_rifle", isWeapon = true, canAttach = true,
	validAttachments = {"scope"}, data = {}}
function target:GetData(key, fallback) return self.data[key] or fallback end
function target:SetData(key, value) self.data[key] = value end

local inventory = {items = {[2] = target}}
function inventory:GetID() return 7 end
function inventory:GetItemByID(id) return self.items[id] end
local character = {GetInventory = function() return inventory end}
local weapon = {ixItem = target}
function weapon:attachSpecificAttachment(name) attached = name end
local player = {
	GetCharacter = function() return character end,
	GetWeapon = function() return weapon end,
	Notify = function() end,
}

ix = {
	weapontables = {attachments = {scope = {slot = 1}}},
	weight = {Update = function(owner) assert(owner == character) end},
}
ITEM = {functions = {}}
dofile("gamemodes/ix_cotz/schema/items/base/sh_attachments.lua")

local attachment = setmetatable({id = 1, invID = 7, player = player, attachName = "scope", attachSlot = 1},
	{__index = ITEM})
inventory.items[1] = attachment
local action = attachment.functions.use
assert(action.OnCanRun(attachment), "an owned attachment can use Install")
assert(not action.OnRun(attachment, {99}), "foreign target IDs cannot install")
assert(not action.OnRun(attachment, {"2"}), "malformed target IDs cannot install")
inventory.items[1] = nil
assert(not action.OnRun(attachment, {2}), "a stale source cannot install")
inventory.items[1] = attachment
assert(action.OnRun(attachment, {2}), "a valid drop or menu action consumes the attachment")
assert(attached == "scope" and target.data.attachments[1] == "scope", "installation saves and mounts the optic")
assert(not action.OnRun(attachment, {2}) and #target.data.attachments == 1, "repeat installs are rejected")

local definition = setmetatable({width = 2, height = 1, legacyAttachmentSize = {1, 1}}, {__index = ITEM})
local originalData = {quality = 80}
local newData = definition:PrepareInventoryItemData(originalData)
assert(newData.attachmentFootprint and newData.quality == 80 and not originalData.attachmentFootprint,
	"newly created attachments persist the new footprint without mutating caller data")

-- Run the schema's ix.item.New detour over a stock Helix-style instance.
local itemLibrary = assert(io.open("gamemodes/ix_cotz/schema/libs/sh_item.lua")):read("*a")
local detour = assert(itemLibrary:match("\n(ix%.item%.cotzBaseNew = .-\nend)\n"))
ix.item = {list = {attachment_scope = definition, plain = {width = 3, height = 2}}}
function ix.item.New(uniqueID, id)
	return setmetatable({id = id, data = {}}, {__index = ix.item.list[uniqueID]})
end
assert(load(detour, "@schema/libs/sh_item.lua"))()
local instance = ix.item.New("attachment_scope", 1)
instance.data = originalData
assert(instance.width == 1 and instance.height == 1, "old saved cells remain safe")
instance.data = newData
assert(instance.width == 2 and instance.height == 1, "loading a resized attachment uses its definition")
instance.data = {cotzAttachmentFootprint = {2, 2}}
assert(instance.width == 2 and instance.height == 2, "migrated rows keep their recorded footprint")
assert(instance.attachName == ITEM.attachName, "other keys still resolve through the definition")
local plain = ix.item.New("plain", 2)
assert(getmetatable(plain).__index == ix.item.list.plain and plain.width == 3, "other items are untouched")
print("PASS: attachment install validation, mounted state and saved footprints")
