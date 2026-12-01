ix.dialogue = ix.dialogue or {}
ix.dialogue.list = ix.dialogue.list or {}

local MENU_ORDER = {
	TradeTopic = 10,
	ServicesTopic = 20,
	StartBarter = 20,
	HideoutUpgrades = 41,
	HealTopic = 30,
	RepairItems = 35,
	WeaponWorkshop = 36,
	StorageTopic = 40,
	PaintSuit = 45,
	CustomizeGear = 45,
	GearCustomizationTopic = 45,
	ChangeSuitVariant = 46,
	PDAAvatarTopic = 47,
	NicknameTopic = 48,
	WishTopic = 49,
	JoinArena = 50,
	AboutWorkTopic = 60,
	GetTask = 65,
	GetTaskByDifficulty = 65,
	AboutProgression = 70,
	TownProgression = 70,
	TaskRewardChoices = 75,
	DefenseVoucher = 78,
	DefenseRewards = 79,
	QuestionsTopic = 80,
	TutorialTopic = 80,
	Introduction = 90,
	BackgroundTopic = 90,
	InterestTopic = 95,
	ServicesBackTopic = 890,
	QuestionsBackTopic = 890,
	TutorialTopicBack = 890,
	GearCustomizationBackTopic = 890,
	BackTopic = 900,
	GOODBYE = 1000,
}

local TOPIC_CATEGORIES = {
	TradeTopic = "trade", ServicesTopic = "service",
	StartBarter = "service", AmmoExchange = "service", HideoutUpgrades = "service",
	HealTopic = "service", ConfirmHeal = "service", RepairItems = "service", ConfirmRepair = "service",
	StorageTopic = "service", OpenStorage = "service", ConfirmStorageUpgrade = "service",
	GearCustomizationTopic = "service", CustomizeGear = "service", PaintSuit = "service",
	PaintView = "service", ConfirmPaint = "service", ChangeSuitVariant = "service",
	ChangeSuitVariantP2 = "service", PDAAvatarTopic = "service", RandomizePDAAvatarTopic = "service",
	NicknameTopic = "service", WishTopic = "service", ConfirmWish = "service", HasWish = "service",
	SpecialSaleTopic = "trade", ConfirmSpecialSale = "trade", JoinArena = "service",
	AboutWorkTopic = "job", GetTask = "job", GetTaskByDifficulty = "job", ConfirmTask = "job",
	ConfirmSupplyTask = "job", TownJobAction = "job", TownDeliveries = "job", TaskRewardChoices = "job",
	AboutProgression = "progression", TownProgression = "progression", TownView = "progression",
	TownHandIn = "progression", TownCommission = "progression", ViewProgression = "progression",
	HandInComplexProgressionItemTopic = "progression",
	ServicesBackTopic = "back", BackTopic = "back", QuestionsBackTopic = "back", GearCustomizationBackTopic = "back",
	TutorialTopicBack = "back", GOODBYE = "back",
}

function ix.dialogue.GetOptionCategory(topicID, option)
	if option and type(option.data) == "table" and option.data.accepted == false then return "back" end
	if option and option.category then return option.category end

	return TOPIC_CATEGORIES[topicID] or "text"
end

function ix.dialogue.OrderOptions(options, mainMenu)
	local indexed = {}
	for index, option in ipairs(options or {}) do
		local id = type(option) == "table" and option.topicID or option
		local rank = 0
		if mainMenu then
			rank = MENU_ORDER[id] or 200
		elseif TOPIC_CATEGORIES[id] == "back" then
			rank = MENU_ORDER[id]
		end
		indexed[#indexed + 1] = {option = option, rank = rank, index = index}
	end
	table.sort(indexed, function(first, second)
		if first.rank == second.rank then
			return first.index < second.index
		end

		return first.rank < second.rank
	end)
	local result = {}
	for _, entry in ipairs(indexed) do
		result[#result + 1] = entry.option
	end

	return result
end

local FLAVOUR_TOPICS = {
	BackgroundTopic = true,
	InterestTopic = true,
	InterestZoneLifeTopic = true,
	InterestTownRelationsTopic = true,
	TutorialTopic = true,
	SpecialtyTopic = true,
	AdviceTopic = true,
	ContactsTopic = true,
}

local function configureQuestions(dialogue)
	local tree = dialogue.tree
	local questions = {}
	local included = {}

	for _, rootID in ipairs({"GREETING", "BackTopic"}) do
		local root = tree[rootID]
		for _, topicID in ipairs(root and root.options or {}) do
			if FLAVOUR_TOPICS[topicID] and tree[topicID] and not included[topicID] then
				questions[#questions + 1] = topicID
				included[topicID] = true
			end
		end
	end

	if #questions == 0 then
		return
	end

	for _, rootID in ipairs({"GREETING", "BackTopic"}) do
		local root = tree[rootID]
		if root then
			local options = {"QuestionsTopic"}
			for _, topicID in ipairs(root.options) do
				if not included[topicID] then
					options[#options + 1] = topicID
				end
			end
			root.options = ix.dialogue.OrderOptions(options, true)
		end
	end

	for topicID, topic in pairs(tree) do
		local isFlavour = FLAVOUR_TOPICS[topicID] or topicID:match("^BackgroundTopic")
			or topicID:match("^Interest") or topicID:match("^TutorialTopic")
		if isFlavour then
			topic.backTopic = "QuestionsBackTopic"
			local options = {}
			for _, option in ipairs(topic.options) do
				options[#options + 1] = option == "BackTopic" and "QuestionsBackTopic" or option
			end
			topic.options = ix.dialogue.OrderOptions(options)
		end
	end

	local function hasQuestions(_, client, target)
		for _, topicID in ipairs(questions) do
			local topic = tree[topicID]
			if topic.statement ~= "" and topic:ShouldAdd(client, target) then
				return true
			end
		end

		return false
	end

	local options = {}
	for _, topicID in ipairs(questions) do
		options[#options + 1] = topicID
	end
	if tree.BackTopic then
		options[#options + 1] = "BackTopic"
	end

	dialogue.addTopic("QuestionsTopic", {
		statement = "Can I ask you something?",
		options = options,
		ShouldAdd = hasQuestions,
	})
	dialogue.addTopic("QuestionsBackTopic", {
		statement = "Back to my questions.",
		options = options,
	})
end

local CUSTOMIZATION_TOPICS = {
	PaintSuit = true, CustomizeGear = true, ChangeSuitVariant = true, PDAAvatarTopic = true,
}

function ix.dialogue.ConfigureCustomization(dialogue)
	local tree = dialogue.tree
	local choices, included = {}, {}
	for _, id in ipairs(tree.GearCustomizationTopic and tree.GearCustomizationTopic.options or {}) do
		if CUSTOMIZATION_TOPICS[id] and tree[id] then
			choices[#choices + 1] = id
			included[id] = true
		end
	end
	for _, rootID in ipairs({"GREETING", "BackTopic"}) do
		local root = tree[rootID]
		for _, id in ipairs(root and root.options or {}) do
			if CUSTOMIZATION_TOPICS[id] and tree[id] and not included[id] then
				choices[#choices + 1] = id
				included[id] = true
			end
		end
	end
	if #choices == 0 or (#choices == 1 and included.CustomizeGear) then return end

	-- Once the services menu has grouped customization, it stays there when this runs again.
	local nested = false
	for _, id in ipairs(tree.ServicesTopic and tree.ServicesTopic.options or {}) do
		nested = nested or id == "GearCustomizationTopic"
	end
	for _, rootID in ipairs({"GREETING", "BackTopic"}) do
		local root = tree[rootID]
		if root then
			local options = {}
			if not nested then options[1] = "GearCustomizationTopic" end
			for _, id in ipairs(root.options) do
				if not included[id] and id ~= "GearCustomizationTopic" then options[#options + 1] = id end
			end
			root.options = ix.dialogue.OrderOptions(options, true)
		end
	end
	for id, topic in pairs(tree) do
		if included[id] or id == "ConfirmPaint" or id == "PaintView" or id == "NotEnoughMoneyPaint"
			or id == "ChangeSuitVariantP2" or id == "NotEnoughMoneySuitVariantChange"
			or id == "RandomizePDAAvatarTopic" then
			topic.returnTopic = "GearCustomizationBackTopic"
			for index, option in ipairs(topic.options or {}) do
				if option == "BackTopic" then topic.options[index] = "GearCustomizationBackTopic" end
			end
		end
	end
	local options = ix.dialogue.OrderOptions(choices)
	options[#options + 1] = "BackTopic"
	dialogue.addTopic("GearCustomizationTopic", {
		statement = "Can you customise my gear?",
		options = options,
		ShouldAdd = function(_, client, target)
			for _, id in ipairs(choices) do
				if tree[id]:ShouldAdd(client, target) then return true end
			end

			return false
		end,
	})
	dialogue.addTopic("GearCustomizationBackTopic", {
		statement = "Back to the gear.", options = options,
	})
end

function ix.dialogue.ConfigureServices(dialogue)
	if not dialogue or not dialogue.townContact then return end
	local tree = dialogue.tree
	local choices, included = {}, {}
	local function collect(options)
		for _, id in ipairs(options or {}) do
			if id ~= "ServicesTopic" and tree[id] and not included[id]
				and ix.dialogue.GetOptionCategory(id, tree[id]) == "service" then
				choices[#choices + 1] = id
				included[id] = true
			end
		end
	end
	collect(tree.ServicesTopic and tree.ServicesTopic.options)
	for _, rootID in ipairs({"GREETING", "BackTopic"}) do
		collect(tree[rootID] and tree[rootID].options)
	end
	if #choices < 2 then return end

	for _, rootID in ipairs({"GREETING", "BackTopic"}) do
		local root = tree[rootID]
		if root then
			local options = {"ServicesTopic"}
			for _, id in ipairs(root.options) do
				if not included[id] and id ~= "ServicesTopic" then options[#options + 1] = id end
			end
			root.options = ix.dialogue.OrderOptions(options, true)
		end
	end

	local visited = {}
	local function redirect(id)
		if visited[id] or id == "BackTopic" or id == "ServicesTopic" or id == "ServicesBackTopic" then return end
		local topic = tree[id]
		if not topic then return end
		visited[id] = true
		topic.backTopic = "ServicesBackTopic"
		topic.returnTopic = topic.returnTopic or "ServicesBackTopic"
		for index, option in ipairs(topic.options or {}) do
			if option == "BackTopic" then
				topic.options[index] = "ServicesBackTopic"
			elseif option == "GearCustomizationBackTopic"
				or ix.dialogue.GetOptionCategory(option, tree[option]) == "service"
				or ix.dialogue.GetOptionCategory(option, tree[option]) == "text" then
				redirect(option)
			end
		end
	end
	for _, id in ipairs(choices) do redirect(id) end
	-- Dynamic confirmation topics may only be reachable through a resolver.
	for id, topic in pairs(tree) do
		if ix.dialogue.GetOptionCategory(id, topic) == "service" then redirect(id) end
	end

	local options = ix.dialogue.OrderOptions(choices, true)
	options[#options + 1] = "BackTopic"
	dialogue.addTopic("ServicesTopic", {
		statement = "What services do you provide?",
		options = options,
		ShouldAdd = function(_, client, target)
			for _, id in ipairs(choices) do
				if tree[id].statement ~= "" and tree[id]:ShouldAdd(client, target) then return true end
			end

			return false
		end,
	})
	dialogue.addTopic("ServicesBackTopic", {
		statement = "Back to your services.", options = options,
	})
end

function ix.dialogue.ConfigureBarterVisibility(dialogue)
	local tree = dialogue.tree
	local barter = tree.StartBarter
	if not barter then return end
	local originalShouldAdd = barter.originalShouldAdd or barter.ShouldAdd
	barter.originalShouldAdd = originalShouldAdd
	barter.ShouldAdd = function(self, client, target)
		if not originalShouldAdd(self, client, target) then return false end
		if ix.npcbarter and #ix.npcbarter.GetActiveBartersForNPC(client:GetCharacter(), target:GetDisplayName()) > 0 then
			return true
		end
		for _, id in ipairs(self.options) do
			local topic = tree[id]
			if topic and ix.dialogue.GetOptionCategory(id, topic) ~= "back"
				and topic.statement ~= "" and topic:ShouldAdd(client, target) then
				return true
			end
		end

		return false
	end
end

function ix.dialogue.LoadFromDir(directory)
	for k, v in ipairs(file.Find(directory.."/*.lua", "LUA")) do
		local niceName = v:sub(4, -5)

		DIALOGUE = ix.dialogue.list[niceName] or {}
			if (PLUGIN) then
				DIALOGUE.plugin = PLUGIN.uniqueID
			end

			DIALOGUE.tree = {}
			local dialogue = DIALOGUE
			DIALOGUE.addTopic = function(topicID, data)
				local topicData = {
					statement = data.statement or "",
					category = data.category,
					quickAction = data.quickAction or topicID == "TradeTopic",
					response = data.response or "",
					preCallback = data.preCallback,
					postCallback = data.postCallback,
					options = ix.dialogue.OrderOptions(data.options, topicID == "GREETING" or topicID == "BackTopic"),
					IsDynamic = data.IsDynamic or false,
					GetDynamicOptions = data.GetDynamicOptions,
					ResolveDynamicOption = data.ResolveDynamicOption,
					IsDynamicFollowup = data.IsDynamicFollowup or false,
					DynamicPreCallback = data.DynamicPreCallback,
					ShouldAdd = data.ShouldAdd or function() return true end
				}

				dialogue.tree[topicID] = topicData
			end

			ix.util.Include(directory.."/"..v)

			if ix.dialogue.ConfigureTaskRewards then ix.dialogue.ConfigureTaskRewards(DIALOGUE) end
			ix.dialogue.ConfigureMutantDefense(DIALOGUE)
			configureQuestions(DIALOGUE)
			ix.dialogue.ConfigureCustomization(DIALOGUE)
			ix.dialogue.ConfigureBarterVisibility(DIALOGUE)

			DIALOGUE.name = DIALOGUE.name or "Unknown"


			ix.dialogue.list[niceName] = DIALOGUE
		DIALOGUE = nil
	end
end

function ix.dialogue.addTopic(id, topicID, statement, response, preCallback, postCallback, options)
	local dialogue = ix.dialogue.list[id]
	if not dialogue then return end

	local topic = {}
	topic.statement = statement or ""
	topic.response = response or ""
	topic.preCallback = preCallback
	topic.postCallback = postCallback
	topic.options = ix.dialogue.OrderOptions(options, topicID == "GREETING" or topicID == "BackTopic")

	dialogue.tree[topicID] = topic
end

function ix.dialogue.getTopic(id, topicID)
	local dialogue = ix.dialogue.list[id]
	if not dialogue then return end

	return dialogue.tree[topicID]
end

ix.util.Include("ix_cotz/plugins/dialogue/integrations/sh_trade.lua")
ix.util.Include("ix_cotz/plugins/dialogue/integrations/sh_hideoutupgrades.lua")
ix.util.Include("ix_cotz/plugins/dialogue/integrations/sh_mutantdefense.lua")

-- Reward topics must be available before DoPluginIncludes registers NPC conversations.
ix.util.Include("ix_cotz/plugins/jobsystem/integrations/sh_dialogue.lua")

hook.Add("DoPluginIncludes", "ixDialogueLib", function(path)
	ix.dialogue.LoadFromDir(path.."/dialogue")
end)

function ix.dialogue.ProgressionTurnIn(topic, client, target, data)
	if CLIENT then
		topic.waitForProgressionResponse = true

		return
	end
	if not istable(data) then
		return
	end
	local accepted, response = ix.progression.TurnIn(client, target, data.progid, data.itemid)
	if not accepted then
		response = "I couldn't accept that delivery. Check what this task still needs and what you're carrying."
	end
	net.Start("cotz/dialogue/progression-response")
	net.WriteEntity(target)
	net.WriteString(response)
	net.Send(client)
end

if SERVER then

-- The client lists the next topic's options before the server applies a choice, so it must rebuild them.
function ix.dialogue.RefreshOptions(client, target, topicID)
	net.Start("cotz/dialogue/refresh-options")
	net.WriteEntity(target)
	net.WriteString(topicID)
	net.Send(client)
end

function ix.dialogue.notify(client, type, text)
	net.Start("ixDialogueNotify")
	net.WriteUInt(type, 4)
	net.WriteString(text)
	net.Send(client)
end

function ix.dialogue.notifyItemGet(client, text)
	ix.dialogue.notify(client, 0, text)
end
function ix.dialogue.notifyItemLost(client, text)
	ix.dialogue.notify(client, 1, text)
end
function ix.dialogue.notifyTaskGet(client, text)
	ix.dialogue.notify(client, 2, text)
end
function ix.dialogue.notifyTaskComplete(client, text)
	ix.dialogue.notify(client, 3, text)
end
function ix.dialogue.notifyMoneyReceive(client, text)
	ix.dialogue.notify(client, 4, text)
end
function ix.dialogue.notifyMoneyLost(client, text)
	ix.dialogue.notify(client, 5, text)
end
function ix.dialogue.notifyReputationReceive(client, text)
	ix.dialogue.notify(client, 6, text)
end
function ix.dialogue.notifyReputationLost(client, text)
	ix.dialogue.notify(client, 7, text)
end

end
