ix.dialogue = ix.dialogue or {}

local CONVERSION_RESPONSES = {
	ready = "Here's what I can change. Any attachments need to come off the suit before you choose.",
	worn = "Take the suit off first. I can't change it while you're wearing it.",
	none = "I can't change anything you're carrying. Bring me a suit whose variant order you've completed.",
}

local function serviceVisible(client, target, service)
	return ix.townNPCs:HasService(client:GetCharacter(), service, target:GetDisplayName())
end

local function addStorage(dialogue)
	dialogue.addTopic("StorageTopic", {
		statement = "Can I use your storage?",
		response = "Tell me what you're leaving. I have room for a careful load.",
		IsDynamic = true,
		options = {"BackTopic"},
		ShouldAdd = function(_, client, target) return serviceVisible(client, target, "storage") end,
		GetDynamicOptions = function(_, client, target) return ix.progression.GetStorageOptions(client, target) end,
		ResolveDynamicOption = function(_, client, target, data)
			return ix.progression.ResolveServiceOffer(client, target, "storage", data)
		end,
	})
	dialogue.addTopic("OpenStorage", {
		response = "Here. Check the load before you take it out.",
		options = {"BackTopic"},
		postCallback = function(_, client, target)
			if SERVER then ix.townNPCs:OpenTownStorage(client, target) end
		end,
	})
	dialogue.addTopic("ConfirmStorageUpgrade", {
		response = "", IsDynamic = true, IsDynamicFollowup = true,
		DynamicPreCallback = function(self, client, target, data)
			ix.progression.ConfirmService(self, client, target, "storage", data)
		end,
		GetDynamicOptions = function()
			return {
				{statement = "Pay for the extra space.", topicID = "ConfirmStorageUpgrade", dyndata = {accepted = true}},
				{statement = "Leave it as it is.", topicID = "ConfirmStorageUpgrade", dyndata = {accepted = false}},
			}
		end,
		ResolveDynamicOption = function(_, client, target, data)
			if SERVER then
				ix.progression.ExecuteService(client, target, "storage", type(data) == "table" and data.accepted == true)
			end

			return "BackTopic"
		end,
	})
	dialogue.addTopic("NotEnoughMoneyStorage", {response = "Come back when you can cover the extra space.",
		options = {"BackTopic"}})
end

local function appendVariants(options, character, target, item, id)
	if not item.baseSuit then return end
	for variantID, variant in pairs(ix.item.list) do
		if variant.baseSuit == item.baseSuit and variantID ~= item.uniqueID
			and ix.townNPCs:CanChangeSuitVariant(character, variantID, target:GetDisplayName()) then
			options[#options + 1] = {statement = item:GetName() .. " to " .. variant.name .. " - "
				.. ix.currency.Get(math.Round(variant.price / 10)), topicID = "ChangeSuitVariant",
				dyndata = {item = id, variant = variantID}}
		end
	end
end

-- The option list silently omits worn and locked suits, so the reply has to say why it is empty.
local function conversionResponse(client, target)
	local character = client:GetCharacter()
	local worn = false
	for id, item in pairs(character:GetInventory():GetItems()) do
		local options = {}
		appendVariants(options, character, target, item, id)
		if #options > 0 then
			if not item:GetData("equip", false) then return CONVERSION_RESPONSES.ready end
			worn = true
		end
	end

	return worn and CONVERSION_RESPONSES.worn or CONVERSION_RESPONSES.none
end

local function hasSuitConversions(client, target)
	local character = client:GetCharacter()
	local npc = target:GetDisplayName()
	if not serviceVisible(client, target, "suitVariants") then return false end
	for id in pairs(ix.townNPCs.variantUnlocks or {}) do
		if ix.townNPCs:CanChangeSuitVariant(character, id, npc) then return true end
	end
	for id in pairs(ix.townNPCs.variantBaseGates or {}) do
		if ix.townNPCs:CanChangeSuitVariant(character, id, npc) then return true end
	end

	return false
end

local function addConversions(dialogue)
	dialogue.addTopic("ChangeSuitVariant", {
		statement = "Can you change my suit to another variant?",
		response = CONVERSION_RESPONSES.ready,
		IsDynamic = true, options = {"BackTopic"},
		preCallback = function(self, client, target)
			if CLIENT then self.response = conversionResponse(client, target) end
		end,
		ShouldAdd = function(_, client, target) return hasSuitConversions(client, target) end,
		GetDynamicOptions = function(_, client, target)
			local options = {}
			local character = client:GetCharacter()
			for id, item in pairs(character:GetInventory():GetItems()) do
				if not item:GetData("equip", false) then appendVariants(options, character, target, item, id) end
			end
			table.sort(options, function(first, second) return first.statement < second.statement end)

			return options
		end,
		ResolveDynamicOption = function(_, client, target, data)
			if SERVER and type(data) == "table" then
				if not ix.townNPCs:ConvertSuit(client, target, data.item, data.variant) then
					client:Notify("Take off the suit and remove its attachments. Check that I can make that variant and that you can cover the fee.")
				end
			end

			return "BackTopic"
		end,
	})
end

local HIDE_RESPONSES = {
	ready = "Show me the one I'm building on. The second gets cut down to reinforce it; you won't see it again.",
	none = "Bring me two hides from the same kind of animal. Different skins stretch differently, and I won't sew a seam that pulls.",
	partner = "Which one goes in with it?",
	requirements = "I'll also need %s for the seams. Which one goes in with it?",
}

local function hideLabel(item)
	local effectiveness = ix.armortables.NormalizeHideEffectiveness(item:GetData("hideEffectiveness"))

	return item:GetName() .. " (" .. effectiveness .. "%)"
end

local function hidePartners(character, kept)
	local partners = {}
	for id in pairs(character:GetInventory():GetItems()) do
		local item = ix.townNPCs:GetCraftableHide(character, id)
		if item and id ~= kept:GetID() and item.uniqueID == kept.uniqueID then partners[#partners + 1] = item end
	end
	table.sort(partners, function(first, second)
		local firstValue = ix.armortables.NormalizeHideEffectiveness(first:GetData("hideEffectiveness"))
		local secondValue = ix.armortables.NormalizeHideEffectiveness(second:GetData("hideEffectiveness"))
		if firstValue ~= secondValue then return firstValue > secondValue end

		return first:GetID() < second:GetID()
	end)

	return partners
end

local function hideOptions(character)
	local options = {}
	for id in pairs(character:GetInventory():GetItems()) do
		local item = ix.townNPCs:GetCraftableHide(character, id)
		if item and #hidePartners(character, item) > 0 then
			options[#options + 1] = {statement = hideLabel(item), topicID = "CombineHides", dyndata = {item = id}}
		end
	end
	table.sort(options, function(first, second) return first.statement < second.statement end)

	return options
end

local function addHideCrafting(dialogue)
	dialogue.addTopic("CombineHides", {
		statement = "Can you stitch two hides into one?",
		response = HIDE_RESPONSES.ready,
		category = "service",
		IsDynamic = true, options = {"BackTopic"},
		preCallback = function(self, client)
			if CLIENT then
				self.response = #hideOptions(client:GetCharacter()) > 0 and HIDE_RESPONSES.ready or HIDE_RESPONSES.none
			end
		end,
		ShouldAdd = function(_, client, target) return ix.townNPCs:IsHideCrafter(target:GetDisplayName()) end,
		GetDynamicOptions = function(_, client) return hideOptions(client:GetCharacter()) end,
		ResolveDynamicOption = function(_, client, target, data) return "CombineHidesPartner", data end,
	})
	dialogue.addTopic("CombineHidesPartner", {
		category = "service",
		IsDynamic = true, IsDynamicFollowup = true, options = {"CombineHides", "BackTopic"},
		DynamicPreCallback = function(self, client, target, data)
			if not CLIENT or type(data) ~= "table" then return end
			local kept = ix.townNPCs:GetCraftableHide(client:GetCharacter(), data.item)
			self.kept = kept and kept:GetID()
			local requirements = kept and ix.townNPCs:DescribeHideRecipe(ix.townNPCs:GetHideRecipe(kept.uniqueID))
			self.response = requirements and requirements ~= "" and string.format(HIDE_RESPONSES.requirements,
				requirements) or HIDE_RESPONSES.partner
		end,
		GetDynamicOptions = function(self, client)
			local character = client:GetCharacter()
			local kept = ix.townNPCs:GetCraftableHide(character, self.kept)
			if not kept then return {} end
			local options = {}
			for _, partner in ipairs(hidePartners(character, kept)) do
				local result = ix.townNPCs:CombineHideEffectiveness(kept:GetData("hideEffectiveness"),
					partner:GetData("hideEffectiveness"))
				options[#options + 1] = {statement = "Use the " .. hideLabel(partner) .. ". Result: " .. result .. "%.",
					topicID = "ConfirmCombineHides", dyndata = {kept = kept:GetID(), consumed = partner:GetID()}}
			end

			return options
		end,
	})
	dialogue.addTopic("ConfirmCombineHides", {
		category = "service",
		ResolveDynamicOption = function(_, client, target, data)
			if SERVER and type(data) == "table" then
				ix.townNPCs:CombineHides(client, target, data.kept, data.consumed)
				ix.dialogue.RefreshOptions(client, target, "CombineHides")
			end

			return "CombineHides"
		end,
	})
end

function ix.dialogue.ConfigureTownServices(dialogue, contact)
	if contact.id == "brass" or contact.id == "carbon" then
		dialogue.addTopic("AmmoExchange", {
			statement = "Can we exchange ammunition?", response = "", IsDynamic = true,
			ShouldAdd = function(_, client, target)
				return #ix.townNPCs:GetAmmoExchanges(client:GetCharacter(), target:GetDisplayName()) > 0
			end,
			options = {"BackTopic"},
			GetDynamicOptions = function(_, client, target)
				local options = {}
				local credits = client:GetCharacter():GetData("townAmmoExchangeRounds", {})
				for _, exchange in ipairs(ix.townNPCs:GetAmmoExchanges(client:GetCharacter(), target:GetDisplayName())) do
					local credit = 0
					for _, input in ipairs(exchange.inputs) do credit = credit + (credits[input.item] or 0) end
					options[#options + 1] = {
						statement = ix.townNPCs:DescribeAmmoExchange(exchange)
							.. (credit > 0 and " (" .. credit .. " rounds already handed in)" or ""),
						topicID = "AmmoExchange", dyndata = {output = exchange.output},
					}
				end

				return options
			end,
			ResolveDynamicOption = function(_, client, target, data)
				if SERVER and type(data) == "table" then ix.townNPCs:ExchangeAmmo(client, target, data.output) end

				return "AmmoExchange"
			end,
		})
		if not dialogue.tree.StartBarter then
			dialogue.addTopic("StartBarter", {
				statement = "What can we barter?", options = {"BackTopic"},
			})
		end
		table.insert(dialogue.tree.StartBarter.options, 1, "AmmoExchange")
		for _, root in ipairs({"GREETING", "BackTopic"}) do
			local options = dialogue.tree[root].options
			options[#options + 1] = "StartBarter"
		end
	end
	local topics = {}
	if contact.id == "suture" then addConversions(dialogue) topics[#topics + 1] = "ChangeSuitVariant" end
	if ix.townNPCs:IsHideCrafter(contact.name) then addHideCrafting(dialogue) topics[#topics + 1] = "CombineHides" end
	for _, topic in ipairs(topics) do
		for _, root in ipairs({"GREETING", "BackTopic"}) do
			local options = dialogue.tree[root].options
			options[#options + 1] = topic
		end
	end
end
