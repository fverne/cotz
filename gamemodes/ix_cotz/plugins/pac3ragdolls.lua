-- luacheck: globals pac

local PLUGIN = PLUGIN

PLUGIN.name = "Revive Corpse PAC3"
PLUGIN.author = "claire, COTZ"
PLUGIN.description = "Shows a downed player's equipped PAC3 gear on their revive corpse."

if SERVER then
	-- Matches the descriptor plugins/pac.lua networks for an equipped item.
	local function GetDescriptor(item)
		if ix.gearAppearance and ix.gearAppearance.IsSupported(item) then
			return {itemID = item:GetID(), appearance = ix.gearAppearance.Normalize(item)}
		end

		return true
	end

	-- Equipped weapons drop their holstered outfit in PlayerDeath (ixStripClip), after this hook, so the corpse
	-- carries a snapshot taken here from the live list plus the equipped gear in the inventory.
	function PLUGIN:DoPlayerDeath(client)
		local character = client:GetCharacter()
		if not client.GetParts or not character then return end

		local snapshot = table.Copy(client:GetParts())

		for _, item in pairs(character:GetInventory():GetItems()) do
			if item:GetData("equip") and item.pacData and not item.isWeapon and snapshot[item.uniqueID] == nil then
				snapshot[item.uniqueID] = GetDescriptor(item)
			end
		end

		timer.Simple(0, function()
			if not IsValid(client) then return end

			local corpse = client:GetNWEntity("cotzSquadRagdoll")
			if IsValid(corpse) then
				corpse:SetNetVar("pacParts", snapshot)
			end
		end)
	end

	-- Re-sends equipped outfits after a revive or respawn. Weapons put their holstered outfit back only when
	-- switched away from, so equipped weapons other than the held one are restored here as well.
	function PLUGIN:PlayerSpawn(client)
		timer.Simple(0, function()
			if not IsValid(client) or not client.AddPart then return end

			local character = client:GetCharacter()
			if not character then return end

			local active = client:GetActiveWeapon()
			local activeClass = IsValid(active) and active:GetClass()

			for _, item in pairs(character:GetInventory():GetItems()) do
				if item:GetData("equip") and item.pacData and not (item.isWeapon and item.class == activeClass) then
					client:AddPart(item.uniqueID, item)
				end
			end
		end)
	end

	return
end

-- While a player waits to be revived, the revive plugin links them to their prop_ragdoll corpse with the
-- "cotzSquadRagdoll" NWEntity (and marks the corpse with the "player" NetVar and "Body" NWBool). PAC3 hides
-- a dead player's own parts when they have no engine ragdoll, so this builds separate copies of the
-- outfits snapshotted at death on the corpse instead of moving the player's parts, leaving the PAC
-- integration plugin's bookkeeping untouched.

local RECONCILE_INTERVAL = 0.5

local corpses = {}

local function IsPACReady()
	return pac and ix.pac and IsValid(pac.LocalPlayer)
end

-- Returns every revive corpse with its owner.
local function FindCorpses()
	local found = {}

	for _, client in player.Iterator() do
		local corpse = client:GetNWEntity("cotzSquadRagdoll")

		if not client:Alive() and IsValid(corpse) then
			found[corpse] = client
		end
	end

	-- Fallback for a corpse whose NWEntity has not arrived yet.
	for _, entity in ipairs(ents.FindByClass("prop_ragdoll")) do
		if not found[entity] and entity:GetNWBool("Body") then
			local owner = entity:GetNetVar("player")

			if IsValid(owner) and owner:IsPlayer() and not owner:Alive() then
				found[entity] = owner
			end
		end
	end

	return found
end

local function GetOutfitKey(uniqueID, descriptor)
	local itemTable = ix.item.list[uniqueID]

	if type(descriptor) ~= "table" or not ix.gearAppearance or not itemTable then
		return uniqueID
	end

	return uniqueID .. "=" .. descriptor.itemID .. ":" .. ix.gearAppearance.Fingerprint(itemTable, descriptor.appearance)
end

-- Prefers the snapshot the server stored on the corpse at death.
local function GetCorpseParts(corpse, owner)
	local parts = corpse:GetNetVar("pacParts")
	if parts and next(parts) then return parts end

	return owner:GetParts() or {}
end

local function GetSignature(parts)
	local keys = {}

	for uniqueID, descriptor in pairs(parts) do
		keys[#keys + 1] = GetOutfitKey(uniqueID, descriptor)
	end

	table.sort(keys)

	return table.concat(keys, ";")
end

local function BuildOutfit(corpse, owner, uniqueID, descriptor)
	local pacData = ix.pac.list[uniqueID]
	if not pacData then return end

	local itemTable = ix.item.list[uniqueID]
	if itemTable and itemTable.pacAdjust then
		pacData = itemTable:pacAdjust(table.Copy(pacData), owner)
	end

	if type(descriptor) == "table" and itemTable and ix.gearAppearance then
		-- The instance key keeps the corpse's part IDs apart from the live player's copy.
		local key = "corpse" .. corpse:EntIndex() .. ":" .. descriptor.itemID
		pacData = ix.gearAppearance.BuildPAC(itemTable, descriptor.appearance, key, pacData)
	end

	return pacData
end

local function ClearCorpse(corpse)
	local state = corpses[corpse]
	if not state then return end

	if IsValid(corpse) and isfunction(corpse.RemovePACPart) then
		for _, tree in pairs(state.trees) do
			corpse:RemovePACPart(tree)
		end
	end

	state.trees = {}
	state.signature = nil
end

local function ApplyCorpse(corpse, owner)
	local state = corpses[corpse]
	local parts = GetCorpseParts(corpse, owner)
	local signature = GetSignature(parts)
	if state.signature == signature then return end

	ClearCorpse(corpse)

	if not isfunction(corpse.AttachPACPart) then
		pac.SetupENT(corpse)
	end

	for uniqueID, descriptor in pairs(parts) do
		local tree = BuildOutfit(corpse, owner, uniqueID, descriptor)

		if tree then
			corpse:AttachPACPart(tree)
			state.trees[uniqueID] = tree
		end
	end

	state.signature = signature
end

local function Reconcile()
	if not IsPACReady() then return end

	local found = FindCorpses()

	for corpse, state in pairs(corpses) do
		if not IsValid(corpse) or found[corpse] ~= state.owner then
			ClearCorpse(corpse)
			corpses[corpse] = nil
		end
	end

	for corpse, owner in pairs(found) do
		if not corpses[corpse] then
			corpses[corpse] = {owner = owner, trees = {}}
			corpse:CallOnRemove("cotz/pac/revive-corpse", function(removed)
				ClearCorpse(removed)
				corpses[removed] = nil
			end)
		end

		if not corpse:IsDormant() then
			ApplyCorpse(corpse, owner)
		end
	end
end

function PLUGIN:OnEntityCreated(entity)
	if entity:GetClass() ~= "prop_ragdoll" then return end

	-- The linking NWEntity and NetVar can arrive after the entity; the timer below also retries.
	timer.Simple(0.1, Reconcile)
end

timer.Create("cotz/pac/revive-corpses", RECONCILE_INTERVAL, 0, Reconcile)

