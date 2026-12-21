local REGISTRY = dofile("lua/cotz/attachment_registry.lua")
local ITEMS = "gamemodes/ix_cotz/schema/items/attachments/"

function include(path) return dofile("lua/" .. path) end
function AddCSLuaFile() end
function Material(path) return path end
function string.StartWith(value, prefix) return value:sub(1, #prefix) == prefix end
function SortedPairs(values)
	local keys = {}
	for key in pairs(values) do keys[#keys + 1] = key end
	table.sort(keys)
	local index = 0

	return function()
		index = index + 1
		local key = keys[index]
		if key then return key, values[key] end
	end
end
function table.Copy(source)
	local result = {}
	for key, value in pairs(source) do
		result[key] = type(value) == "table" and table.Copy(value) or value
	end

	return result
end
function table.HasValue(values, target)
	for _, value in pairs(values) do
		if value == target then return true end
	end

	return false
end

local registrations = {}
CustomizableWeaponry = {
	colorableParts = {COLOR_TYPE_SIGHT = 1},
	registerAttachment = function(_, attachment) registrations[attachment.name] = attachment end,
	findAttachment = function(_, id) return registrations[id] end,
}
ix = {util = {GetMaterial = Material}}
SERVER, CLIENT = true, false
dofile("lua/cw/shared/attachments/cw_cotz_gamma_extra.lua")
for _, definition in pairs(REGISTRY.attachments) do
	if not registrations[definition.source] then
		dofile("lua/cw/shared/attachments/" .. definition.source .. ".lua")
	end
end
dofile("lua/cotz/register_attachments.lua")
dofile("gamemodes/ix_cotz/schema/libs/sh_weapontables.lua")

local itemIDs = {}
for id, definition in pairs(REGISTRY.attachments) do
	local attachment = assert(registrations[id], id .. " has a CW registration")
	assert(attachment.displayName == definition.name, id .. " has one inventory and CW name")
	assert(not itemIDs[definition.uID], id .. " has a unique item")
	itemIDs[definition.uID] = true
	ITEM = {}
	dofile(ITEMS .. "sh_" .. definition.uID .. ".lua")
	assert(ITEM.attachName == id and ITEM.attachSlot == definition.slot, id .. " item points to its CW slot")
	assert(ix.weapontables.attachments[id].uID == definition.uID, id .. " resolves when detached")
end
for legacy, id in pairs(REGISTRY.attachmentAliases) do
	assert(registrations[id], legacy .. " points to a registered attachment")
end
for legacy, id in pairs(REGISTRY.itemAliases) do
	assert(itemIDs[id], legacy .. " points to a registered inventory item")
end

local profiles = include("cotz/weapon_attachment_profiles.lua")
local checked = {gamma = 0, zona = 0}
for class in pairs(profiles.weapons) do
	local pack = class:match("^cw_cotz_(%a+)_")
	if checked[pack] then
		local seen = {}
		for _, id in ipairs(profiles.GetSights(class)) do
			assert(not seen[id], class .. " lists " .. id .. " twice")
			assert(REGISTRY.attachments[id] and registrations[id].isSight, class .. " has a canonical sight")
			seen[id] = true
		end
		for _, mount in ipairs((profiles.GetExtraMounts(class) or {}).optics or {}) do
			assert(seen[mount.id], class .. " can equip every fitted optic")
		end
		checked[pack] = checked[pack] + 1
	end
end
assert(checked.gamma > 100 and checked.zona > 100, "both packs were checked")
assert(profiles.ResolveAttachmentID("md_eotech", "cw_cotz_gamma_howa20") == "md_cotz_eot")
assert(profiles.ResolveAttachmentID("md_eotech", "cw_unknown") == "md_cotz_e0t2")
assert(profiles.ResolveAttachmentID("md_saker", "cw_cotz_zona_akm") == "md_saker")

-- The Skorpions use the vz.61 Improved model for its top rail, and the SA-58 AUS mounts its kits' sights.
for _, class in ipairs({"cw_skorpion", "cw_skorpion_9x19", "cw_gepardpdw"}) do
	local model = "models/cotz/zona/vz61_scorpion_m1/w_vz61_scorpion_m1.mdl"
	assert(profiles.GetSourceClass(class, model) == "cw_cotz_zona_vz61_scorpion_m1", class .. " uses the vz.61 Improved")
	assert(table.HasValue(profiles.GetSights(class, model), "md_cotz_rmr"), class .. " mounts rail sights")
end
local kitSights = profiles.GetSights("cw_cotz_zona_fal_aus", "models/cotz/zona/fal_aus/w_fal_aus.mdl")
for _, id in ipairs({"md_cotz_acog", "md_cotz_specter", "md_cotz_leupold"}) do
	assert(table.HasValue(kitSights, id), "the SA-58 AUS mounts " .. id)
end

-- A restaged weapon can supply a fitted section the snapshot did not include for that class.
weapons = {GetStored = function()
	return {
		CotzSourceOptics = {{
			id = "md_eotech",
			model = "models/cotz/gamma/attachments/c_eotech_exps3_1234567890.mdl",
		}},
	}
end}
assert(profiles.GetEmbeddedOptics("cw_cotz_gamma_restaged").md_eotech == "md_cotz_exps3")
print("Attachment registry items, CW registrations, mounted fits and aliases passed.")
