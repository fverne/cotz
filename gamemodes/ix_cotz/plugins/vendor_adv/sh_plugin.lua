-- luacheck: globals VENDOR_BUY VENDOR_SELL VENDOR_BOTH VENDOR_WELCOME VENDOR_LEAVE VENDOR_NOTRADE
-- VENDOR_PRICE
-- luacheck: globals VENDOR_STOCK VENDOR_MODE VENDOR_MAXSTOCK VENDOR_SELLANDBUY VENDOR_SELLONLY
-- VENDOR_BUYONLY VENDOR_TEXT

local PLUGIN = PLUGIN

PLUGIN.name = "Vendors - Advanced"
PLUGIN.author = "Chessnut - expanded by gumlefar"
PLUGIN.description = "Adds NPC vendors that can sell things."

-- PLEASE NOTE: Requires the "dialogue" plugin present in the plugin folder, or this plugin will not
-- function correctly

CAMI.RegisterPrivilege({
	Name = "Helix - Manage Vendors",
	MinAccess = "admin",
})

VENDOR_BUY = 1
VENDOR_SELL = 2
VENDOR_BOTH = 3

-- Keys for vendor messages.
VENDOR_WELCOME = 1
VENDOR_LEAVE = 2
VENDOR_NOTRADE = 3

-- Keys for item information.
VENDOR_PRICE = 1
VENDOR_STOCK = 2
VENDOR_MODE = 3
VENDOR_MAXSTOCK = 4
VENDOR_RESTOCK_INTERVAL = 5
VENDOR_RESTOCK_AMOUNT = 6
VENDOR_RESTOCK_TIME = 7
VENDOR_TASK_PROGRESS = 8

-- Sell and buy the item.
VENDOR_SELLANDBUY = 1
-- Only sell the item to the player.
VENDOR_SELLONLY = 2
-- Only buy the item from the player.
VENDOR_BUYONLY = 3

ix.vendorStock = ix.vendorStock or {}

local CONSUMABLE_CATEGORIES = {
	["Consumables"] = true,
	["Aid"] = true,
	["Cooked Meat"] = true,
	["Cookable Meat"] = true,
}
local FREQUENT_DRINKS = {
	drink_bottlewater = true,
	drink_bottlewaterdirty = true,
	drink_canwater = true,
	drink_bottletea = true,
}
local FUEL_ITEMS = {value_kerosene = true, lowtiercookerfuel = true}

function ix.vendorStock.FormatStock(count, maximum, fraction)
	local text = string.format("Stock: %d/%d", count, maximum)
	if (fraction or 0) > 0 then
		text = text .. string.format(" (+%.2f restock credit)", fraction)
	end

	return text
end

function ix.vendorStock.GetPolicy(uniqueID)
	if uniqueID == "drink_bottlewater" then
		return 1, 12
	end
	local item = ix.item.list[uniqueID] or {}
	local prefix = uniqueID:match("^([^_]+)_")
	if item.isAmmo then
		return 4, 12
	end
	if prefix == "food" or prefix == "meal" or FREQUENT_DRINKS[uniqueID] then
		return 4, 12
	end
	if uniqueID:match("^medic_bandage_") or uniqueID:match("^medic_medkit_")
		or uniqueID:match("^medic_antirad_") then
		return 3, 12
	end
	if CONSUMABLE_CATEGORIES[item.category] or FUEL_ITEMS[uniqueID]
		or prefix == "drug" or prefix == "medic" or prefix == "miscaid" or prefix == "drink" then
		return 2, 12
	end

	return 1, 48
end

-- Explicit per-item terms, such as a town contact's supplyStockOverrides, replace the category policy.
function ix.vendorStock.ApplyDefaults(items, overrides)
	for uniqueID, data in pairs(items) do
		if data[VENDOR_MODE] ~= VENDOR_BUYONLY then
			local terms = overrides and overrides[uniqueID]
			local maximum, interval = ix.vendorStock.GetPolicy(uniqueID)
			local amount = 1
			if terms then
				maximum, interval, amount = terms.maximum, terms.interval, terms.amount
			end
			data[VENDOR_STOCK] = math.Clamp(data[VENDOR_STOCK] or maximum, 0, maximum)
			data[VENDOR_MAXSTOCK] = maximum
			data[VENDOR_RESTOCK_INTERVAL] = interval
			data[VENDOR_RESTOCK_AMOUNT] = amount
		end
	end
end

if SERVER then
	util.AddNetworkString("ixVendorAdvOpen")
	util.AddNetworkString("ixVendorAdvClose")
	util.AddNetworkString("ixVendorAdvTrade")

	util.AddNetworkString("ixVendorAdvEdit")
	util.AddNetworkString("ixVendorAdvEditFinish")
	util.AddNetworkString("ixVendorAdvEditor")
	util.AddNetworkString("ixVendorAdvMoney")
	util.AddNetworkString("ixVendorAdvStock")
	util.AddNetworkString("ixVendorAdvAddItem")

	util.AddNetworkString("ixVendorAdvTemplate")

	function PLUGIN:PlayerLoadedCharacter(client)
		local vendor = client.ixVendorAdv
		if IsValid(vendor) then
			for index = #vendor.receivers, 1, -1 do
				if vendor.receivers[index] == client then
					table.remove(vendor.receivers, index)
				end
			end
		end
		client.ixVendorAdv = nil
		client.ixVendorAdvEditing = nil
		net.Start("ixVendorAdvClose")
		net.Send(client)
	end

	function PLUGIN:SaveData()
		local data = {}

		local vendors = ents.FindByClass("ix_vendor_adv")
		table.Add(vendors, ents.FindByClass("ix_sherpa_vendor"))
		for _, entity in ipairs(vendors) do
			local bodygroups = {}

			for _, v in ipairs(entity:GetBodyGroups() or {}) do
				bodygroups[v.id] = entity:GetBodygroup(v.id)
			end

			data[#data + 1] = {
				class = entity:GetClass(),
				sherpaID = entity.sherpaID,
				sherpaRecord = entity.sherpaRecord,
				name = entity:GetDisplayName(),
				description = entity:GetDescription(),
				pos = entity:GetPos(),
				angles = entity:GetAngles(),
				model = entity:GetModel(),
				skin = entity:GetSkin(),
				bodygroups = bodygroups,
				bubble = entity:GetNoBubble(),
				items = entity.items,
				factions = entity.factions,
				classes = entity.classes,
				scale = entity.scale,
				dialogueid = entity.dialogueid,
				soundgroup = entity:GetSoundGroup(),
				animgroup = entity:GetAnimGroupId(),
				idleanim = entity:GetIdleAnim(),
				buyall = entity:GetBuyAll(),
				sherpa = entity:GetSherpa(),
			}
		end

		self:SetData(data)
	end

	function PLUGIN:LoadData()
		for _, v in ipairs(self:GetData() or {}) do
			local class = v.class == "ix_sherpa_vendor" and v.class or "ix_vendor_adv"
			local entity = ents.Create(class)
			entity:SetPos(v.pos)
			entity:SetAngles(v.angles)
			entity:Spawn()

			entity:SetModel(v.model)
			entity:SetSkin(v.skin or 0)
			entity:InitPhysObj()

			entity:SetNoBubble(v.bubble)
			entity:SetDisplayName(v.name)
			entity:SetDescription(v.description)

			for id, bodygroup in pairs(v.bodygroups or {}) do
				entity:SetBodygroup(id, bodygroup)
			end

			local items = {}

			for uniqueID, data in pairs(v.items) do
				items[tostring(uniqueID)] = data
			end
			ix.firearmMigration.RemapKeys(items)

			entity.items = items
			entity.factions = v.factions or {}
			entity.classes = v.classes or {}
			entity.money = nil
			entity.scale = v.scale or 0.5
			entity.dialogueid = v.dialogueid
			entity:SetSoundGroup(v.soundgroup or "")
			entity:SetAnimGroupId(v.animgroup or 0)
			entity:SetIdleAnim(v.idleanim or "")
			entity:SetBuyAll(v.buyall or false)
			entity:SetSherpa(v.sherpa or class == "ix_sherpa_vendor")
			entity.sherpaID, entity.sherpaRecord = v.sherpaID, v.sherpaRecord
			if entity:GetSherpa() then ix.sherpa.EnsureIdentity(entity) end
			if not v.sherpa then
				ix.vendorStock.ApplyDefaults(entity.items)
			end
		end
	end

	function PLUGIN:CanVendorSellItem(client, vendor, itemID)
		local tradeData = vendor.items[itemID]
		local char = client:GetCharacter()

		if not tradeData or not char then
			return false
		end

		if not char:HasMoney(tradeData[1] or 0) then
			return false
		end

		return true
	end

	ix.log.AddType("vendorUse", function(client, ...)
		local arg = { ... }

		return string.format("%s used the '%s' vendor.", client:Name(), arg[1])
	end)

	net.Receive("ixVendorAdvClose", function(length, client)
		local entity = client.ixVendorAdv

		if IsValid(entity) then
			for k, v in ipairs(entity.receivers) do
				if v == client then
					table.remove(entity.receivers, k)

					break
				end
			end

			client.ixVendorAdv = nil
			client.ixVendorAdvEditing = nil
		end
	end)

	local function updateEditReceivers(receivers, key, value)
		if string.sub(key, 1, 5) == "stock" then
			local editors = {}
			for _, client in ipairs(receivers) do
				if IsValid(client) and client.ixVendorAdvEditing then
					editors[#editors + 1] = client
				end
			end
			receivers = editors
		end
		net.Start("ixVendorAdvEdit")
		net.WriteString(key)
		net.WriteType(value)
		net.Send(receivers)
	end

	net.Receive("ixVendorAdvEdit", function(length, client)
		if not CAMI.PlayerHasAccess(client, "Helix - Manage Vendors", nil) then
			return
		end

		local entity = client.ixVendorAdv

		if not IsValid(entity) then
			return
		end

		if client.ixVendorAdvEditing ~= entity then return end
		local key = net.ReadString()
		local data = net.ReadType()
		if ix.sherpa and ix.sherpa.IsVendor(entity) and not ix.sherpa.ValidateAppearanceEdit(client, entity, key, data) then return end
		local feedback = true

		if key == "name" then
			entity:SetDisplayName(data)
		elseif key == "description" then
			entity:SetDescription(data)
		elseif key == "dialogueid" then
			entity:SetDialogueID(data)
		elseif key == "bubble" then
			entity:SetNoBubble(data)
		elseif key == "mode" then
			local uniqueID = data[1]

			entity.items[uniqueID] = entity.items[uniqueID] or {}
			entity.items[uniqueID][VENDOR_MODE] = data[2]

			updateEditReceivers(entity.receivers, key, data)
		elseif key == "price" then
			local uniqueID = data[1]
			data[2] = tonumber(data[2])

			if data[2] then
				data[2] = math.Round(data[2])
			end

			entity.items[uniqueID] = entity.items[uniqueID] or {}
			entity.items[uniqueID][VENDOR_PRICE] = data[2]

			updateEditReceivers(entity.receivers, key, data)

			data = uniqueID
		elseif key == "stockDisable" then
			local uniqueID = data

			if not isstring(uniqueID) or not ix.item.list[uniqueID] then
				return
			end

			entity.items[uniqueID] = entity.items[uniqueID] or {}
			entity.items[uniqueID][VENDOR_MAXSTOCK] = nil

			updateEditReceivers(entity.receivers, key, uniqueID)
		elseif key == "stockMax" then
			local uniqueID = data[1]
			data[2] = math.max(math.Round(tonumber(data[2]) or 1), 1)

			entity.items[uniqueID] = entity.items[uniqueID] or {}
			entity.items[uniqueID][VENDOR_MAXSTOCK] = data[2]
			entity.items[uniqueID][VENDOR_STOCK] =
				math.Clamp(entity.items[uniqueID][VENDOR_STOCK] or data[2], 1, data[2])

			data[3] = entity.items[uniqueID][VENDOR_STOCK]

			updateEditReceivers(entity.receivers, key, data)

			data = uniqueID
		elseif key == "stock" then
			local uniqueID = data[1]

			entity.items[uniqueID] = entity.items[uniqueID] or {}

			if not entity.items[uniqueID][VENDOR_MAXSTOCK] then
				data[2] = math.max(math.Round(tonumber(data[2]) or 0), 0)
				entity.items[uniqueID][VENDOR_MAXSTOCK] = data[2]
			end

			data[2] =
				math.Clamp(math.Round(tonumber(data[2]) or 0), 0, entity.items[uniqueID][VENDOR_MAXSTOCK])
			entity.items[uniqueID][VENDOR_STOCK] = data[2]

			updateEditReceivers(entity.receivers, key, data)

			data = uniqueID
		elseif key == "stockInterval" then
			local uniqueID = data[1]

			entity.items[uniqueID] = entity.items[uniqueID] or {}

			data[2] = math.max(tonumber(data[2]) or 0, 0.1)
			entity.items[uniqueID][VENDOR_RESTOCK_INTERVAL] = data[2]

			updateEditReceivers(entity.receivers, key, data)
		elseif key == "stockAmount" then
			local uniqueID = data[1]

			entity.items[uniqueID] = entity.items[uniqueID] or {}

			data[2] = math.max(tonumber(data[2]) or 0, 0)
			entity.items[uniqueID][VENDOR_RESTOCK_AMOUNT] = data[2]

			updateEditReceivers(entity.receivers, key, data)
		elseif key == "faction" then
			local faction = ix.faction.teams[data]

			if faction then
				entity.factions[data] = not entity.factions[data]

				if not entity.factions[data] then
					entity.factions[data] = nil
				end
			end

			local uniqueID = data
			data = { uniqueID, entity.factions[uniqueID] }
		elseif key == "class" then
			local class

			for _, v in ipairs(ix.class.list) do
				if v.uniqueID == data then
					class = v

					break
				end
			end

			if class then
				entity.classes[data] = not entity.classes[data]

				if not entity.classes[data] then
					entity.classes[data] = nil
				end
			end

			local uniqueID = data
			data = { uniqueID, entity.classes[uniqueID] }
		elseif key == "model" then
			entity:SetModel(data)
			entity:InitPhysObj()
			entity:SetAnim()
		elseif key == "useMoney" then
			entity:SetMoney()
		elseif key == "money" then
			entity:SetMoney()
			feedback = false
		elseif key == "scale" then
			data = tonumber(data) or 0.5

			entity.scale = data

			updateEditReceivers(entity.receivers, key, data)
		elseif key == "soundgroup" then
			entity:SetSoundGroup(data)
		elseif key == "animgroup" then
			for id, name in pairs(ix.npctemplates.animtemplatestranslation) do
				if data == name then data = id break end
			end
			entity:SetAnimGroupId(tonumber(data) or 0)
			entity:SetAnim()
		elseif key == "idleanim" then
			entity:SetIdleAnim(data)
			entity:SetAnim()
		end

		if ix.sherpa and ix.sherpa.IsVendor(entity) then ix.sherpa.SaveAppearance(entity) end
		PLUGIN:SaveData()

		if feedback then
			local receivers = {}

			for _, v in ipairs(entity.receivers) do
				if CAMI.PlayerHasAccess(v, "Helix - Manage Vendors", nil) then
					receivers[#receivers + 1] = v
				end
			end

			net.Start("ixVendorAdvEditFinish")
			net.WriteString(key)
			net.WriteType(data)
			net.Send(receivers)
		end
	end)

	net.Receive("ixVendorAdvTemplate", function(length, client)
		local entity = client.ixVendorAdv

		local templateName = net.ReadString()

		if IsValid(entity) and client.ixVendorAdvEditing == entity
			and CAMI.PlayerHasAccess(client, "Helix - Manage Vendors", nil)
			and not (ix.sherpa and ix.sherpa.IsVendor(entity)) then
			entity:LoadTemplate(templateName)
		end
	end)

	net.Receive("ixVendorAdvTrade", function(length, client)
		if (client.ixVendorAdvTry or 0) < CurTime() then
			client.ixVendorAdvTry = CurTime() + 0.5
		else
			return client:NotifyLocalized("vendorBuyCooldown")
		end

		local entity = client.ixVendorAdv
		local character = client:GetCharacter()
		if not character or not IsValid(entity) or not entity:CanAccess(client) then
			return
		end
		-- Sherpa stock uses real item instances and its own authoritative transaction endpoint.
		if ix.sherpa and ix.sherpa.IsVendor(entity) then return ix.sherpa.Open(client, entity) end
		local isSherpaClient = false

		if not IsValid(entity) or client:GetPos():Distance(entity:GetPos()) > 192 then
			return
		end

		local uniqueID = net.ReadString()
		local itemInstanceID = net.ReadUInt(32)
		local isSellingToVendor = net.ReadBool()
		local soldItem = isSellingToVendor and ix.item.instances[itemInstanceID]
		if soldItem and soldItem.isFieldCargo then return end
		if isSellingToVendor and ix.townNPCs
			and ix.townNPCs:CanSellItem(uniqueID, entity:GetDisplayName()) == false then return end

		if not ix.item.list[uniqueID] then
			return
		end

		if
			not isSellingToVendor
			and not ix.progression.CanBuyItem(character, entity:GetDisplayName(), uniqueID)
		then
			return
		end

		if not entity.items[uniqueID] and not isSherpaClient and not entity:GetBuyAll() then
			return
		end

		if hook.Run("CanPlayerTradeWithVendor", client, entity, uniqueID, isSellingToVendor) ~= false then
			local price = entity:GetPrice(uniqueID, isSellingToVendor, isSellingToVendor and itemInstanceID or nil)

			if isSellingToVendor then
				local found = false
				local name

				if not entity:HasMoney(price) then
					return client:NotifyLocalized("vendorNoMoney")
				end

				local invOkay = true
				local quantity

				for _, v in pairs(client:GetCharacter():GetInventory():GetItems()) do
					local item = ix.item.instances[v:GetID()]
					if
						item
						and v.uniqueID == uniqueID
						and v:GetID() ~= 0
						and v:GetID() == itemInstanceID
						and v:GetData("equip", false) == false
					then
						quantity = item:GetData("quantity", item.quantity or item.ammoAmount)
						timer.Simple(0.1, function()
							client:SelectWeapon(
								"ix_hands"
									or "tfa_nmrih_combatknife"
									or "tfa_nmrih_oldknife"
									or "tfa_nmrih_shankknife"
									or "tfa_nmrih_survivalknife"
							) -- yuck
						end)
						invOkay = v:Remove()
						found = true
						name = L(v.name, client)

						break
					end
				end

				if not found then
					return
				end

				if not invOkay then
					client:GetCharacter():GetInventory():Sync(client, true)

					return client:NotifyLocalized("tellAdmin", "trd!iid")
				end

				if isSherpaClient then
					client:Notify("Gave item to vendor.")
				else
					client:GetCharacter():GiveMoney(price)
					ix.economyStats.RecordVendorSale(character, ix.item.list[uniqueID], price)
					client:NotifyLocalized("businessSell", name, ix.currency.Get(price))
				end

				local item = ix.item.list[uniqueID]
				local itemMaxQuant
				if item.ammoAmount then
					itemMaxQuant = item.ammoAmount
				else
					itemMaxQuant = item.quantity
				end

				if itemMaxQuant and quantity and (quantity < itemMaxQuant) then
					-- item is not full quantity, vendor doesnt restock it :)
				elseif item:GetData("durability", 100) ~= 100 or item:GetData("wear", 100) ~= 100 then
					-- item is not pristine, its not added to the vendor stock :)
				else
					if isSherpaClient then
						entity:SherpaAddStock(uniqueID, 1, character)
					end
				end

				character:Save()
				PLUGIN:SaveData()
				hook.Run("CharacterVendorTraded", client, entity, uniqueID, isSellingToVendor)
			else
				if not entity:CanSellToPlayer(client, uniqueID) then
					return
				end

				local stock = entity:GetStock(uniqueID, character)

				if stock == nil and isSherpaClient then
					stock = 0
				end

				if stock and stock < 1 then
					return client:NotifyLocalized("vendorNoStock")
				end

				if not client:GetCharacter():HasMoney(price) and not isSherpaClient then
					return client:NotifyLocalized("canNotAfford")
				end

				local name = L(ix.item.list[uniqueID].name, client)

				if isSherpaClient then
					client:Notify("Took item from vendor.")
				else
					client:GetCharacter():TakeMoney(price)
					local purchase = ix.item.list[uniqueID]
					local kind = ix.economyStats.GetConsumableKind(purchase)
					local spendingKey = purchase.isAmmo and "ammoSpent" or "vendorSpent"
					if kind then spendingKey = kind == "drink" and "drinkSpent" or "foodSpent" end
					ix.economyStats.Record(character, spendingKey, price)
					client:NotifyLocalized("businessPurchase", name, ix.currency.Get(price))
				end

				if not client:GetCharacter():GetInventory():Add(uniqueID) then
					ix.item.SpawnTemporary(uniqueID, client:GetItemDropPos())
					client:NotifyLocalized("vendorItemDropped")
				else
					net.Start("ixVendorAdvAddItem")
					net.WriteString(uniqueID)
					net.WriteUInt(0, 32)
					net.Send(client)
				end

				if isSherpaClient then
					entity:SherpaTakeStock(uniqueID, 1, character)
				else
					entity:TakeStock(uniqueID, 1, character)
				end

				character:Save()
				PLUGIN:SaveData()
				hook.Run("CharacterVendorTraded", client, entity, uniqueID, isSellingToVendor)
			end
		else
			client:NotifyLocalized("vendorNoTrade")
		end
	end)
else
	VENDOR_TEXT = {}
	VENDOR_TEXT[VENDOR_SELLANDBUY] = "vendorBoth"
	VENDOR_TEXT[VENDOR_BUYONLY] = "vendorBuy"
	VENDOR_TEXT[VENDOR_SELLONLY] = "vendorSell"

	net.Receive("ixVendorAdvClose", function()
		if IsValid(ix.gui.vendorEditor) then
			ix.gui.vendorEditor:Remove()
		end
		if IsValid(ix.gui.vendor) then
			ix.gui.vendor:Remove()
		end
	end)

	net.Receive("ixVendorAdvOpen", function()
		local entity = net.ReadEntity()

		if not IsValid(entity) then
			return
		end

		net.ReadUInt(16)
		entity.money = nil
		entity.items = net.ReadTable()
		entity.scale = net.ReadFloat()

		ix.gui.vendor = vgui.Create("ixVendorAdv")
		ix.gui.vendor:SetReadOnly(false)
		ix.gui.vendor:Setup(entity)
	end)

	net.Receive("ixVendorAdvEditor", function()
		local entity = net.ReadEntity()

		if not IsValid(entity) or not CAMI.PlayerHasAccess(LocalPlayer(), "Helix - Manage Vendors", nil) then
			return
		end

		net.ReadUInt(16)
		entity.money = nil
		entity.items = net.ReadTable()
		entity.scale = net.ReadFloat()
		entity.messages = net.ReadTable()
		entity.factions = net.ReadTable()
		entity.classes = net.ReadTable()
		entity.dialogueid = net.ReadString()

		ix.gui.vendor = vgui.Create("ixVendorAdv")
		ix.gui.vendor:SetReadOnly(true)
		ix.gui.vendor:Setup(entity)
		ix.gui.vendorEditor = vgui.Create("ixVendorAdvEditor")
	end)

	net.Receive("ixVendorAdvEdit", function()
		local panel = ix.gui.vendor

		if not IsValid(panel) then
			return
		end

		local entity = panel.entity

		if not IsValid(entity) then
			return
		end

		local key = net.ReadString()
		local data = net.ReadType()

		if key == "mode" then
			entity.items[data[1]] = entity.items[data[1]] or {}
			entity.items[data[1]][VENDOR_MODE] = data[2]

			if not data[2] then
				panel:removeItem(data[1])
			elseif data[2] == VENDOR_SELLANDBUY then
				panel:addItem(data[1])
			else
				panel:addItem(data[1], data[2] == VENDOR_SELLONLY and "selling" or "buying")
				panel:removeItem(data[1], data[2] == VENDOR_SELLONLY and "buying" or "selling")
			end
		elseif key == "price" then
			local uniqueID = data[1]

			entity.items[uniqueID] = entity.items[uniqueID] or {}
			entity.items[uniqueID][VENDOR_PRICE] = tonumber(data[2])
		elseif key == "stockDisable" then
			if entity.items[data] then
				entity.items[data][VENDOR_MAXSTOCK] = nil
			end
		elseif key == "stockMax" then
			local uniqueID = data[1]
			local value = data[2]
			local current = data[3]

			entity.items[uniqueID] = entity.items[uniqueID] or {}
			entity.items[uniqueID][VENDOR_MAXSTOCK] = value
			entity.items[uniqueID][VENDOR_STOCK] = current
		elseif key == "stock" then
			local uniqueID = data[1]
			local value = data[2]

			entity.items[uniqueID] = entity.items[uniqueID] or {}

			if not entity.items[uniqueID][VENDOR_MAXSTOCK] then
				entity.items[uniqueID][VENDOR_MAXSTOCK] = value
			end

			entity.items[uniqueID][VENDOR_STOCK] = value
		elseif key == "stockInterval" then
			local uniqueID = data[1]
			local value = data[2]

			entity.items[uniqueID] = entity.items[uniqueID] or {}

			if not entity.items[uniqueID][VENDOR_RESTOCK_AMOUNT] then
				entity.items[uniqueID][VENDOR_RESTOCK_AMOUNT] = 1
			end

			entity.items[uniqueID][VENDOR_RESTOCK_INTERVAL] = value
		elseif key == "stockAmount" then
			local uniqueID = data[1]
			local value = data[2]

			entity.items[uniqueID] = entity.items[uniqueID] or {}

			if not entity.items[uniqueID][VENDOR_RESTOCK_INTERVAL] then
				entity.items[uniqueID][VENDOR_RESTOCK_INTERVAL] = 1
			end
			entity.items[uniqueID][VENDOR_RESTOCK_AMOUNT] = value
		elseif key == "scale" then
			entity.scale = data
		end
	end)

	net.Receive("ixVendorAdvEditFinish", function()
		local panel = ix.gui.vendor
		local editor = ix.gui.vendorEditor

		if not IsValid(panel) or not IsValid(editor) then
			return
		end

		local entity = panel.entity

		if not IsValid(entity) then
			return
		end

		local key = net.ReadString()
		local data = net.ReadType()

		if key == "name" then
			editor.name:SetText(data)
		elseif key == "description" then
			editor.description:SetText(data)
		elseif key == "dialogueid" then
			editor.dialogueid:SetText(data)
		elseif key == "bubble" then
			editor.bubble.noSend = true
			editor.bubble:SetValue(data and 1 or 0)
		elseif key == "mode" then
			if data[2] == nil then
				editor.lines[data[1]]:SetValue(2, L("none"))
			else
				editor.lines[data[1]]:SetValue(2, L(VENDOR_TEXT[data[2]]))
			end
		elseif key == "price" then
			editor.lines[data]:SetValue(3, entity:GetPrice(data))
		elseif key == "stockDisable" then
			editor.lines[data]:SetValue(4, "-")
		elseif key == "stockMax" or key == "stock" then
			local current, max = entity:GetStock(data)

			editor.lines[data]:SetValue(4, current .. "/" .. max)
		elseif key == "stockInterval" then
			local _, amount = entity:GetStockInterval(data[1])

			editor.lines[data[1]]:SetValue(5, data[2] .. ":" .. amt)
		elseif key == "stockAmount" then
			local interval, _ = entity:GetStockInterval(data[1])

			editor.lines[data[1]]:SetValue(5, interval .. ":" .. data[2])
		elseif key == "faction" then
			local uniqueID = data[1]
			local state = data[2]
			local editPanel = ix.gui.editorFaction

			entity.factions[uniqueID] = state

			if IsValid(editPanel) and IsValid(editPanel.factions[uniqueID]) then
				editPanel.factions[uniqueID]:SetChecked(state == true)
			end
		elseif key == "class" then
			local uniqueID = data[1]
			local state = data[2]
			local editPanel = ix.gui.editorFaction

			entity.classes[uniqueID] = state

			if IsValid(editPanel) and IsValid(editPanel.classes[uniqueID]) then
				editPanel.classes[uniqueID]:SetChecked(state == true)
			end
		elseif key == "model" then
			editor.model:SetText(entity:GetModel())
		elseif key == "scale" then
			editor.sellScale.noSend = true
			editor.sellScale:SetValue(data)
		elseif key == "soundgroup" then
			entity:SetSoundGroup(data)
		elseif key == "animgroup" then
			entity:SetAnimGroupId(data)
		end

		surface.PlaySound("buttons/button14.wav")
	end)

	net.Receive("ixVendorAdvMoney", function()
		local panel = ix.gui.vendor

		if not IsValid(panel) then
			return
		end

		local entity = panel.entity

		if not IsValid(entity) then
			return
		end

		net.ReadUInt(16)
		entity.money = nil

		local editor = ix.gui.vendorEditor

		if IsValid(editor) then
			editor.money:SetDisabled(true)
			editor.money:SetEnabled(false)
			editor.money:SetText("∞")
		end
	end)

	net.Receive("ixVendorAdvStock", function()
		local panel = ix.gui.vendor

		if not IsValid(panel) then
			return
		end

		local entity = panel.entity

		if not IsValid(entity) then
			return
		end

		local uniqueID = net.ReadString()
		local amount = net.ReadUInt(16)
		local maximum = net.ReadUInt(16)
		local fraction = net.ReadUInt(14) / 10000
		local mode = net.ReadUInt(2)
		local price = net.ReadBool() and net.ReadFloat() or nil
		local interval = net.ReadFloat()
		local restockAmount = net.ReadUInt(16)

		entity.items[uniqueID] = entity.items[uniqueID] or {}
		entity.items[uniqueID][VENDOR_STOCK] = amount
		entity.items[uniqueID][VENDOR_MAXSTOCK] = maximum
		entity.items[uniqueID][VENDOR_TASK_PROGRESS] = fraction
		entity.items[uniqueID][VENDOR_MODE] = mode ~= 0 and mode or nil
		entity.items[uniqueID][VENDOR_PRICE] = price
		entity.items[uniqueID][VENDOR_RESTOCK_INTERVAL] = interval
		entity.items[uniqueID][VENDOR_RESTOCK_AMOUNT] = restockAmount
		local itemPanel = panel.sellingList and panel.sellingList[uniqueID]
		if amount > 0 and not IsValid(itemPanel) then
			panel:addItem(uniqueID, "selling")
			itemPanel = panel.sellingList[uniqueID]
		end
		if IsValid(itemPanel) and IsValid(itemPanel.stock) then
			itemPanel.stock.curstock = amount
			itemPanel.stock:SetText(
				ix.vendorStock.FormatStock(amount, maximum, fraction)
			)
			if amount == 0 then
				itemPanel:Remove()
			end
		end

		local editor = ix.gui.vendorEditor

		if IsValid(editor) then
			local _, max = entity:GetStock(uniqueID)

			editor.lines[uniqueID]:SetValue(4, amount .. "/" .. max)
		end
	end)

	net.Receive("ixVendorAdvAddItem", function()
		local uniqueID = net.ReadString()
		local itemInstanceID = net.ReadUInt(32)

		if IsValid(ix.gui.vendor) then
			ix.gui.vendor:addItem(uniqueID, "buying", itemInstanceID)
		end
	end)
end

properties.Add("vendor_edit", {
	MenuLabel = "Edit Vendor",
	Order = 999,
	MenuIcon = "icon16/user_edit.png",

	Filter = function(self, entity, client)
		if not IsValid(entity) then
			return false
		end
		if entity:GetClass() ~= "ix_vendor_adv" and not (ix.sherpa and ix.sherpa.IsVendor(entity)) then
			return false
		end
		if not gamemode.Call("CanProperty", client, "vendor_edit", entity) then
			return false
		end

		return CAMI.PlayerHasAccess(client, "Helix - Manage Vendors", nil)
	end,

	Action = function(self, entity)
		self:MsgStart()
		net.WriteEntity(entity)
		self:MsgEnd()
	end,

	Receive = function(self, length, client)
		local entity = net.ReadEntity()

		if not IsValid(entity) then
			return
		end
		if not self:Filter(entity, client) then
			return
		end

		entity.receivers[#entity.receivers + 1] = client

		local itemsTable = {}

		for k, v in pairs(entity.items) do
			if not table.IsEmpty(v) then
				itemsTable[k] = v
			end
		end

		client.ixVendorAdv = entity
		client.ixVendorAdvEditing = entity

		net.Start("ixVendorAdvEditor")
		net.WriteEntity(entity)
		net.WriteUInt(entity.money or 0, 16)
		net.WriteTable(itemsTable)
		net.WriteFloat(entity.scale or 0.5)
		net.WriteTable(entity.messages)
		net.WriteTable(entity.factions)
		net.WriteTable(entity.classes)
		net.WriteString(entity.dialogueid)
		net.Send(client)
	end,
})

if SERVER then
	ix.log.AddType("vendorTraded", function(client, ...)
		local arg = { ... }
		local isSell = arg[1]
		local itemName = arg[2]
		local vendorName = arg[3]

		if isSell then
			return Format("%s sold '%s' to vendor %s.", client:Name(), itemName, vendorName)
		else
			return Format("%s bought '%s' from vendor %s.", client:Name(), itemName, vendorName)
		end
	end)

	function PLUGIN:CharacterVendorTraded(client, entity, uniqueID, isSellingToVendor)
		ix.log.Add(
			client,
			"vendorTraded",
			isSellingToVendor,
			ix.item.list[uniqueID]:GetName(),
			entity:GetDisplayName()
		)
	end
end
