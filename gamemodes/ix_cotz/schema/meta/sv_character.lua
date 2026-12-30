local originalSync = ix.meta.character.Sync

-- SetData's noReplication argument only suppresses updates, not Helix's initial character sync.
-- Vendor history and admin economy counters stay server-side; their UIs receive filtered snapshots.
function ix.meta.character:Sync(receiver)
	if receiver ~= self.player then
		return originalSync(self, receiver)
	end

	local data = {}

	for key, value in pairs(self.vars) do
		local definition = ix.char.vars[key]

		if definition and not definition.bNoNetworking then
			data[key] = value
		end
	end

	if data.data then
		local characterData = {}

		for key, value in pairs(data.data) do
			if key ~= "vendorStock" and key ~= "vendorRestockClaims" and key ~= "economyStats" then
				characterData[key] = value
			end
		end

		data.data = characterData
	end

	ix.characterNetwork.SendInfo(self, data, receiver)
end

-- COTZ override of the bundled Helix CHAR:Save (gamemodes/helix/gamemode/core/meta/sh_character.lua).
-- Table columns are only written when their contents changed since the last confirmed write, so periodic
-- saves stop rewriting progression and stock. Scalars are always written: hideout and squad queries also
-- update those columns directly. A var can define GetSaveData(value, character) to store a trimmed copy.
function ix.meta.character:Save(callback)
	if self.isBot or hook.Run("CharacterPreSave", self) == false then
		return
	end

	self.cotzSavedColumns = self.cotzSavedColumns or {}
	self.cotzPendingColumns = self.cotzPendingColumns or {}

	local saved, pending, written = self.cotzSavedColumns, self.cotzPendingColumns, {}
	local query = mysql:Update("ix_characters")

	for key, definition in pairs(ix.char.vars) do
		local field, value = definition.field, self.vars[key]

		if field and value ~= nil and not definition.bSaveLoadInitialOnly then
			if istable(value) then
				local encoded = util.TableToJSON(definition.GetSaveData and definition.GetSaveData(value, self) or value)

				if saved[field] ~= encoded then
					-- Unknown until the database confirms it, so a failed write is always retried.
					saved[field] = nil
					pending[field] = written
					written[field] = encoded
					query:Update(field, encoded)
				end
			else
				saved[field] = nil
				query:Update(field, tostring(value))
			end
		end
	end

	query:Where("id", self:GetID())
	query:Callback(function()
		for field, encoded in pairs(written) do
			-- A newer save of the same column is still in flight; only that one may confirm it.
			if pending[field] == written then
				saved[field] = encoded
				pending[field] = nil
			end
		end

		if callback then
			callback()
		end

		hook.Run("CharacterPostSave", self)
	end)
	query:Execute()
end
