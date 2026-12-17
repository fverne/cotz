local PLUGIN = PLUGIN

util.AddNetworkString("cotz/equipment/refresh")
util.AddNetworkString("cotz/equipment/action")

PLUGIN.restoring = {}
PLUGIN.pending = setmetatable({}, {__mode = "k"})
PLUGIN.refreshing = {}

function PLUGIN:ShouldRestoreInventory(characterID, inventoryID, inventoryType)
	if not inventoryType then self.restoring[tonumber(inventoryID)] = true end
end

function PLUGIN:OnCharacterCreated(client, character)
	self:ConfigureInventory(character:GetInventory())
end

function PLUGIN:CharacterLoaded(character)
	self:ConfigureInventory(character:GetInventory())
end

function PLUGIN:QueueRefresh(inventory)
	local id = inventory:GetID()
	if self.refreshing[id] then return end
	self.refreshing[id] = true
	timer.Simple(0, function()
		self.refreshing[id] = nil
		if ix.item.inventories[id] ~= inventory then return end
		local receivers = inventory:GetReceivers()
		if #receivers == 0 then return end
		inventory:Sync(receivers)
		net.Start("cotz/equipment/refresh")
			net.WriteUInt(id, 32)
		net.Send(receivers)
	end)
end

local function clearItemFootprint(item, inventory)
	for column = item.gridX, item.gridX + item.width - 1 do
		local slots = inventory.slots[column]
		if slots then
			for row = item.gridY, item.gridY + item.height - 1 do
				if slots[row] == item then slots[row] = nil end
			end
		end
	end
end

function PLUGIN:RelocateItem(item, inventory, x, y)
	clearItemFootprint(item, inventory)
	item.gridX = x
	item.gridY = y

	for column = x, x + item.width - 1 do
		inventory.slots[column] = inventory.slots[column] or {}

		for row = y, y + item.height - 1 do
			inventory.slots[column][row] = item
		end
	end

	self:QueueRefresh(inventory)
end

function PLUGIN:GetPending(client)
	local pending = self.pending[client]
	if pending and (pending.expires < CurTime()
		or (pending.delayed and not client:GetNetVar("ix_noMenuAllowed"))) then
		self.pending[client] = nil
		return
	end

	return pending
end

function PLUGIN:RunWithContext(context, callback)
	local previous = self.actionContext
	local oldPlayer = context.item.player
	self.actionContext = context
	context.item.player = context.client
	-- Item callbacks are foreign code. Always release our context if one raises an error, then report it.
	local success, result = xpcall(callback, debug.traceback)
	context.item.player = oldPlayer
	self.actionContext = previous
	if not success then
		self.pending[context.client] = nil
		error(result, 0)
	end

	return result
end

function PLUGIN:ValidateContext(context)
	local client = context.client
	if not IsValid(client) or client:GetCharacter() ~= context.character then return false end
	if ix.item.instances[context.item.id] ~= context.item then return false end
	if (context.item:GetData("equip") == true) ~= context.wasEquipped then return false end
	local allowed, reason = self:CheckEquipmentAction(context.item, client, context.equipping, false, context.position)
	if not allowed then client:Notify(reason) return false end
	local callback = context.item.functions[context.action]

	return not callback.OnCanRun or callback.OnCanRun(context.item) ~= false
end

function PLUGIN:GetSwapReturnPosition(swap)
	local inventory, incoming, outgoing = swap.inventory, swap.incoming, swap.outgoing
	local x, y = swap.sourceX, swap.sourceY
	if inventory:CanItemFit(x, y, outgoing.width, outgoing.height, incoming) then return x, y end
	-- A wider or taller item may fit over the freed cells at a nearby anchor.
	for row = math.max(1, y - outgoing.height + 1), y + incoming.height - 1 do
		for column = math.max(1, x - outgoing.width + 1), x + incoming.width - 1 do
			if inventory:CanItemFit(column, row, outgoing.width, outgoing.height, incoming) then
				return column, row
			end
		end
	end

	return self:GetUnequipPosition(outgoing, inventory)
end

function PLUGIN:ValidateSwap(swap)
	local client, inventory = swap.client, swap.inventory
	local incoming, outgoing = swap.incoming, swap.outgoing
	if not IsValid(client) or client:GetCharacter() ~= swap.character
		or swap.character:GetInventory() ~= inventory or not inventory.vars.cotzEquipmentWidth
		or not inventory:OnCheckAccess(client) then return end
	if incoming.gridX ~= swap.sourceX or incoming.gridY ~= swap.sourceY
		or inventory:GetItemAt(swap.sourceX, swap.sourceY) ~= incoming or incoming:GetData("equip")
		or self:GetSlotItems(inventory)[swap.index] ~= outgoing
		or (outgoing:GetData("equip") == true) ~= swap.wasEquipped then return end

	local allowed, reason = self:CheckEquipmentAction(incoming, client, true, false, nil, outgoing)
	if not allowed then return nil, reason end
	local x, y = self:GetSwapReturnPosition(swap)
	if not x then return nil, "The equipped item does not fit in your backpack." end
	allowed, reason = self:CheckEquipmentAction(outgoing, client, false, false, {x, y}, incoming)
	if not allowed then return nil, reason end
	local slotX, slotY = self:GetStoragePosition(self:GetItemSlots(incoming)[1])
	if not self.inventoryOriginals.CanItemFit(inventory, slotX, slotY, incoming.width, incoming.height, outgoing) then
		return nil, "The equipment slot is occupied."
	end

	for _, item in ipairs({incoming, outgoing}) do
		local action = item == incoming and "Equip" or "EquipUn"
		local callback = item.functions[action]
		if ix.item.instances[item.id] ~= item or IsValid(item.entity) then return end
		if not item.bAllowMultiCharacterInteraction and item:GetPlayerID() == client:SteamID64()
			and item:GetCharacterID() and item:GetCharacterID() ~= swap.character:GetID() then return end
		if hook.Run("CanPlayerInteractItem", client, action, item) == false then return end
		if item == incoming or swap.wasEquipped then
			if not callback then return end
			if callback.OnCanRun and not self:RunWithContext({item = item, client = client}, function()
				return callback.OnCanRun(item) ~= false
			end) then return end
		end
	end

	return {x, y}
end

function PLUGIN:RunSwapAction(swap, item, action)
	local context = {item = item, client = swap.client, swap = swap}
	self:RunWithContext(context, function()
		self.serverOriginals.PerformInventoryAction(swap.client, action, item, swap.inventory:GetID())
		if context.finish then
			-- The dispatcher releases item.player before the scheduled callback would normally run.
			item.player = swap.client
			context.finish(swap.client)
		end
	end)
end

local function saveSwap(swap)
	if swap.inventory.noSave then return end
	local incoming, outgoing = swap.incoming, swap.outgoing
	-- Update both rows in one statement so a reload cannot observe half of a swap.
	mysql:RawQuery(string.format(
		"UPDATE ix_items SET x = CASE item_id WHEN %d THEN %d ELSE %d END, "
		.. "y = CASE item_id WHEN %d THEN %d ELSE %d END, "
		.. "data = CASE item_id WHEN %d THEN '%s' ELSE '%s' END WHERE item_id IN (%d, %d)",
		incoming.id, incoming.gridX, outgoing.gridX,
		incoming.id, incoming.gridY, outgoing.gridY,
		incoming.id, mysql:Escape(util.TableToJSON(incoming.data)),
		mysql:Escape(util.TableToJSON(outgoing.data)),
		incoming.id, outgoing.id
	))
end

local function reserveReturnSpace(swap)
	local reserved = {}
	local inventory = swap.inventory
	local x, y = swap.position[1], swap.position[2]
	-- Equip callbacks can return excess ammo to the backpack before setting equip.
	for column = x, x + swap.outgoing.width - 1 do
		inventory.slots[column] = inventory.slots[column] or {}
		local slots = inventory.slots[column]
		for row = y, y + swap.outgoing.height - 1 do
			if not slots[row] then
				slots[row] = swap.incoming
				reserved[#reserved + 1] = {slots, row}
			end
		end
	end

	return reserved
end

local function releaseReturnSpace(swap)
	for _, cell in ipairs(swap.reserved or {}) do
		if cell[1][cell[2]] == swap.incoming then cell[1][cell[2]] = nil end
	end
	swap.reserved = nil
end

function PLUGIN:FinishSwap(swap)
	local position, reason = self:ValidateSwap(swap)
	if not position then
		if reason then swap.client:Notify(reason) end
		return
	end
	swap.position = position
	swap.reserved = reserveReturnSpace(swap)
	local incoming, outgoing = swap.incoming, swap.outgoing
	local success, failure = xpcall(function()
		if swap.wasEquipped then self:RunSwapAction(swap, outgoing, "EquipUn") end
		if not outgoing:GetData("equip") then self:RunSwapAction(swap, incoming, "Equip") end
	end, debug.traceback)
	releaseReturnSpace(swap)
	if not swap.moved then
		if swap.wasEquipped and not outgoing:GetData("equip") then
			local restored, restoreFailure = xpcall(function()
				self:RunSwapAction(swap, outgoing, "Equip")
			end, debug.traceback)
			if not restored then ErrorNoHalt(restoreFailure .. "\n") end
		end
		swap.client:Notify("Could not swap equipment.")
	end
	saveSwap(swap)
	self:QueueRefresh(swap.inventory)
	if not success then ErrorNoHalt(failure .. "\n") end
end

function PLUGIN:StartSwap(client, inventory, index, incoming, outgoing)
	if self:GetPending(client) or client:GetNetVar("ix_noMenuAllowed") then return end
	if (client.cotzEquipmentNextAction or 0) > CurTime() then return end
	client.cotzEquipmentNextAction = CurTime() + 0.25
	if not incoming.gridX or not incoming.gridY or self:IsEquipmentCell(incoming.gridX) then return end
	local swap = {
		client = client, character = client:GetCharacter(), inventory = inventory, index = index,
		incoming = incoming, outgoing = outgoing, sourceX = incoming.gridX, sourceY = incoming.gridY,
		wasEquipped = outgoing:GetData("equip") == true, delayed = true,
	}
	local position, reason = self:ValidateSwap(swap)
	if not position then
		if reason then client:Notify(reason) end
		return
	end
	local duration = (incoming.isBodyArmor or outgoing.isBodyArmor) and ix.config.Get("suitTimings", 6) or ((incoming.isWeapon or outgoing.isWeapon) and ix.config.Get("weaponTimings", 4) or ix.config.Get("gearTimings", 4))
	swap.expires = CurTime() + duration + 1
	self.pending[client] = swap
	timer.Simple(duration + 1, function()
		if self.pending[client] == swap then self.pending[client] = nil end
	end)
	ix.util.PlayerPerformBlackScreenAction(client, "Swapping equipment...", duration, function(player)
		if self.pending[player] ~= swap then return end
		swap.delayed = false
		self:FinishSwap(swap)
		self.pending[player] = nil
	end)
end

function PLUGIN:InstallServerCompatibility()
	if self.serverInstaller == self.InstallServerCompatibility then return end
	local originals = self.serverOriginals or {
		Restore = ix.inventory.Restore,
		SetData = ix.meta.item.SetData,
		PerformInventoryAction = ix.item.PerformInventoryAction,
		BlackScreenAction = ix.util.PlayerPerformBlackScreenAction,
	}
	originals.ItemAction = originals.ItemAction or ix.util.PlayerPerformItemAction
	self.serverOriginals = originals
	self.serverInstaller = self.InstallServerCompatibility

	function ix.inventory.Restore(ids, width, height, callback)
		if not istable(ids) then return originals.Restore(ids, width, height, callback) end
		local dimensions = {}
		local expanded = {}

		for id, info in pairs(ids) do
			expanded[id] = info
			if PLUGIN.restoring[id] then
				PLUGIN.restoring[id] = nil
				dimensions[id] = {info[1], info[2]}
				expanded[id] = {PLUGIN.storageWidth, math.max(info[2], PLUGIN.storageHeight), info[3]}
			end
		end

		return originals.Restore(expanded, width, height, function(inventory)
			local size = dimensions[inventory:GetID()]
			if size then PLUGIN:ConfigureInventory(inventory, size[1], size[2]) end
			if callback then callback(inventory) end
		end)
	end

	function ix.meta.item:SetData(key, value, receivers, noSave, noCheckEntity)
		local inventory = ix.item.inventories[self.invID]
		local context = PLUGIN.actionContext
		local swap = context and context.swap
		if swap and (self == swap.incoming or self == swap.outgoing) then
			if self == swap.incoming and key == "equip" and value == true and not swap.moved then
				local x, y = swap.position[1], swap.position[2]
				local slotX, slotY = PLUGIN:GetStoragePosition(PLUGIN:GetItemSlots(self)[1])
				releaseReturnSpace(swap)
				PLUGIN:RelocateItem(self, inventory, slotX, slotY)
				PLUGIN:RelocateItem(swap.outgoing, inventory, x, y)
				swap.moved = true
			end

			return originals.SetData(self, key, value, receivers, true, noCheckEntity)
		end
		local slots = key == "equip" and PLUGIN:GetItemSlots(self) or {}
		if #slots == 0 or not inventory or not inventory.vars.cotzEquipmentWidth
			or (self:GetData("equip") == true) == (value == true) then
			return originals.SetData(self, key, value, receivers, noSave, noCheckEntity)
		end
		local x, y

		if value == true then
			x, y = PLUGIN:GetStoragePosition(slots[1])
			local fits = PLUGIN.inventoryOriginals.CanItemFit(inventory, x, y, self.width, self.height, self)
			if not fits then error("The equipment storage region is already occupied", 2) end
		elseif PLUGIN:IsEquipmentCell(self.gridX)
			or (PLUGIN.actionContext and PLUGIN.actionContext.item == self and PLUGIN.actionContext.position) then
			local context = PLUGIN.actionContext
			if not (context and context.item == self and context.dropping) then
				x, y = PLUGIN:GetUnequipPosition(self, inventory, context and context.position)
				if not x then error("Equipment must have backpack space before unequipping", 2) end
			end
		end

		if x then PLUGIN:RelocateItem(self, inventory, x, y) end
		PLUGIN:QueueRefresh(inventory)
		originals.SetData(self, key, value, receivers, true, noCheckEntity)
		if not noSave and not inventory.noSave then
			local query = mysql:Update("ix_items")
				query:Update("data", util.TableToJSON(self.data))
				query:Update("x", self.gridX)
				query:Update("y", self.gridY)
				query:Where("item_id", self.id)
			query:Execute()
		end
	end

	function ix.item.PerformInventoryAction(client, action, target, inventoryID, data)
		local item = isnumber(target) and ix.item.instances[target] or target
		if not istable(item) or #PLUGIN:GetItemSlots(item) == 0 then
			return originals.PerformInventoryAction(client, action, target, inventoryID, data)
		end
		if PLUGIN:GetPending(client) then return end
		if (client.cotzEquipmentNextAction or 0) > CurTime() then return end
		client.cotzEquipmentNextAction = CurTime() + 0.25
		local equipping = action == "Equip"
		local changing = equipping or action == "EquipUn"
		if not changing then
			-- A drop goes straight to the world; it must not require a temporary backpack position.
			if (action == "drop" or action == "throwaway") and PLUGIN:IsEquipmentCell(item.gridX) then
				local allowed, reason = PLUGIN:CheckEquipmentAction(item, client, false, true)
				if not allowed then client:Notify(reason) return end
				local context = {item = item, client = client, character = client:GetCharacter(), dropping = true}

				return PLUGIN:RunWithContext(context, function()
					return originals.PerformInventoryAction(client, action, target, inventoryID, data)
				end)
			end

			return originals.PerformInventoryAction(client, action, target, inventoryID, data)
		end
		if not item.functions[action] then return end
		local position = not equipping and istable(data) and data.equipmentPosition or nil
		local allowed, reason = PLUGIN:CheckEquipmentAction(item, client, equipping, false, position)
		if not allowed then client:Notify(reason) return end
		local context = {
			item = item, client = client, character = client:GetCharacter(), action = action,
			equipping = equipping, position = position,
			wasEquipped = item:GetData("equip") == true, expires = CurTime() + 1,
		}
		PLUGIN.pending[client] = context
		local result = PLUGIN:RunWithContext(context, function()
			return originals.PerformInventoryAction(client, action, target, inventoryID, data)
		end)
		if not context.delayed then PLUGIN.pending[client] = nil end

		return result
	end

	function ix.util.PlayerPerformItemAction(client, item, text, duration, callback)
		local context = PLUGIN.actionContext
		if context and context.swap and context.client == client and context.item == item then
			context.finish = callback
			return true
		end

		return originals.ItemAction(client, item, text, duration, callback)
	end

	function ix.util.PlayerPerformBlackScreenAction(client, text, duration, callback)
		local context = PLUGIN.actionContext
		if not context or context.client ~= client or context.dropping then
			return originals.BlackScreenAction(client, text, duration, callback)
		end
		if context.swap then
			context.finish = callback
			return true
		end
		context.delayed = true
		context.expires = CurTime() + duration + 1
		timer.Simple(duration + 1, function()
			if PLUGIN.pending[client] == context then PLUGIN.pending[client] = nil end
		end)

		return originals.BlackScreenAction(client, text, duration, function(player)
			if PLUGIN.pending[player] ~= context then return end
			PLUGIN:RunWithContext(context, function()
				if PLUGIN:ValidateContext(context) and callback then callback(player) end
			end)
			PLUGIN.pending[player] = nil
		end)
	end
end

net.Receive("cotz/equipment/action", function(_, client)
	if (client.cotzEquipmentNextRequest or 0) > CurTime() then return end
	client.cotzEquipmentNextRequest = CurTime() + 0.25
	local item = ix.item.instances[net.ReadUInt(32)]
	local index = net.ReadUInt(4)
	local equipping = net.ReadBool()
	local position
	if net.ReadBool() then position = {net.ReadUInt(6), net.ReadUInt(6)} end
	if not item or not PLUGIN.slots[index] then return end
	local matches = false

	for _, slotIndex in ipairs(PLUGIN:GetItemSlots(item)) do
		if slotIndex == index then matches = true break end
	end

	if not matches then return end
	if equipping then
		local character = client:GetCharacter()
		local inventory = character and character:GetInventory()
		local outgoing = inventory and PLUGIN:GetSlotItems(inventory)[index]
		if outgoing and outgoing ~= item then
			PLUGIN:StartSwap(client, inventory, index, item, outgoing)
			return
		end
	end
	-- A third-party drop veto can leave an already unequipped item in its reserved cells.
	if not equipping and not item:GetData("equip") and PLUGIN:IsEquipmentCell(item.gridX) then
		if PLUGIN:GetPending(client) then return end
		local allowed, reason = PLUGIN:CheckEquipmentAction(item, client, false, false, position)
		if not allowed then client:Notify(reason) return end
		local inventory = client:GetCharacter():GetInventory()
		local x, y = PLUGIN:GetUnequipPosition(item, inventory, position)
		PLUGIN:RelocateItem(item, inventory, x, y)
		if not inventory.noSave then
			local query = mysql:Update("ix_items")
				query:Update("x", x)
				query:Update("y", y)
				query:Where("item_id", item.id)
			query:Execute()
		end
		return
	end

	ix.item.PerformInventoryAction(client, equipping and "Equip" or "EquipUn", item, item.invID,
		position and {equipmentPosition = position})
end)
