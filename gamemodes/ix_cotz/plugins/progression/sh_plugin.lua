PLUGIN.name = "Progression"
PLUGIN.author = "gumlefar"
PLUGIN.desc = ("Persistent character progression with shared world unlocks " .. "and personal NPC services.")

ix.progression = ix.progression or {}
-- Rebuild the registry on reload so removed milestones cannot remain active.
ix.progression.definitions = {}

PLUGIN.checktime = 0

function ix.progression.Register(progressionID, data)
	data.id = progressionID
	ix.progression.definitions[progressionID] = data
end

ix.util.Include("libs/sh_expansion.lua")
ix.util.Include("libs/sh_services.lua")
ix.util.Include("definitions/sh_requirementpools.lua")

ix.util.Include("definitions/sh_computer_story.lua")
ix.util.Include("definitions/sh_computerprog.lua")
ix.util.Include("definitions/sh_hoarderprog.lua")
ix.util.Include("definitions/sh_noosphereprog.lua")
ix.util.Include("definitions/sh_communityprog.lua")

function PLUGIN:LoadData()
	local saved = self:GetData() or {}
	self.worldUnlocks = saved.worldUnlocks or {}
end

function PLUGIN:SaveData()
	self:SetData({worldUnlocks = self.worldUnlocks or {}})
end

if SERVER then
	function PLUGIN:PlayerLoadedCharacter(client, character, previousCharacter)
		ix.progression.InitializeCharacterProgression(character)
	end

	function PLUGIN:PostLoadData()
		ix.progression.AuditDefinitions()
		self.worldDataLoaded = true
		self:SetupProgressionWorld()
	end

	function PLUGIN:Think()
		if not self.worldDataLoaded or (self.checktime or 0) > CurTime() then
			return
		end
		self.checktime = CurTime() + 15
		self:SetupProgressionWorld()
	end
end

function PLUGIN:CreateMenuButtons(tabs)
	tabs["progression"] = function(container)
		ix.cotzUI.Scale(1)
		local search = ix.cotzUI.StyleEntry(container:Add("DTextEntry"))
		search:Dock(TOP)
		search:DockMargin(0, 0, 0, ix.cotzUI.Scale(12))
		ix.cotzUI.SetHeight(search, 34)
		search:SetPlaceholderText("Search contacts, requests, items or rewards")
		search:SetUpdateOnType(true)
		local paintEntry = search.Paint
		search.Paint = function(control, width, height)
			paintEntry(control, width, height)
			if control:GetText() == "" and not control:HasFocus() then
				draw.SimpleText(control:GetPlaceholderText(), "cotzUISmall", ix.cotzUI.Scale(8), height / 2,
					ix.cotzUI.colors.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			end
		end

		local scroll = container:Add("DScrollPanel")
		scroll:Dock(FILL)
		ix.cotzUI.StyleScroll(scroll)

		local title = scroll:Add("DLabel")
		title:SetText("Your Progression")
		title:SetFont("cotzUITitle")
		title:SetTextColor(ix.cotzUI.colors.text)
		title:Dock(TOP)
		title:InvalidateLayout(true)
		title:SetAutoStretchVertical(true)

		local intro = scroll:Add("DLabel")
		intro:SetWrap(true)
		intro:SetFont("cotzUISmall")
		intro:SetTextColor(ix.cotzUI.colors.muted)
		intro:SetText("Speak with your contacts about what they need. Their requests and promised rewards will be recorded here.")
		intro:Dock(TOP)
		intro:DockMargin(0, 16, 0, 0)
		intro:SetAutoStretchVertical(true)

		local character = LocalPlayer():GetCharacter()
		local known = character:GetData("knownProgressionTopics", {})
		local npcIdentifiers = {}
		for name in pairs(ix.townNPCs and ix.townNPCs.byName or {}) do
			local discovered = false
			for id in pairs(known) do
				local definition = ix.progression.definitions[id]
				if definition and definition.keyNpc == name then discovered = true break end
			end
			if discovered and ix.progression.CanUseNPC(character, name) then
				npcIdentifiers[#npcIdentifiers + 1] = name
			end
		end
		table.sort(npcIdentifiers)

		local cards = {}
		for _, npcIdentifier in pairs(npcIdentifiers) do
			local card = ix.cotzUI.Card(scroll)
			local searchText = {npcIdentifier}
			local npcTitle = card:Add("DLabel")
			npcTitle:SetWrap(true)
			npcTitle:SetFont("cotzUILabel")
			npcTitle:SetTextColor(ix.cotzUI.colors.teal)
			npcTitle:SetText(npcIdentifier)
			npcTitle:Dock(TOP)
			npcTitle:DockMargin(0, 16, 0, 0)
			npcTitle:SetAutoStretchVertical(true)

			local capacityItems = {}
			for _, definition in pairs(ix.progression.definitions) do
				for _, reward in ipairs(definition.stockUnlocks or {}) do
					if reward.npc == npcIdentifier then
						for _, itemID in ipairs(reward.items) do
							local bonus = ix.progression.GetStockBonus(character, npcIdentifier, itemID)
							if bonus > 0 then
								capacityItems[itemID] = bonus
							end
						end
					end
				end
			end
			local capacityText = {}
			for itemID, bonus in pairs(capacityItems) do
				capacityText[#capacityText + 1] = ix.item.list[itemID].name .. ": +" .. bonus
			end
			table.sort(capacityText)
			searchText[#searchText + 1] = table.concat(capacityText, "; ")
			if #capacityText > 0 then
				local label = card:Add("DLabel")
				label:SetFont("cotzUISmall")
				label:SetTextColor(ix.cotzUI.colors.muted)
				label:SetWrap(true)
				label:SetText("Extra stock reserved for you: "
					.. table.concat(capacityText, "; ") .. ".")
				label:Dock(TOP)
				label:SetAutoStretchVertical(true)
			end

			local earned = ix.progression.GetEarnedServiceText(character, npcIdentifier)
			searchText[#searchText + 1] = earned
			if earned ~= "" then
				local label = card:Add("DLabel")
				label:SetFont("cotzUISmall")
				label:SetTextColor(ix.cotzUI.colors.muted)
				label:SetWrap(true)
				label:SetText(earned)
				label:Dock(TOP)
				label:SetAutoStretchVertical(true)
			end

			local requests = ix.progression.GetKnownActiveProgressions(character, npcIdentifier)
			for _, id in ipairs(requests) do
				local definition = ix.progression.definitions[id]
				searchText[#searchText + 1] = definition.name
				local progressionStatus = definition.requirementSlots
						and ix.progression.GetComplexProgressionValue(character, id)
					or ix.progression.GetLine(character, id)

				local spacer = card:Add("DPanel")
				spacer:Dock(TOP)
				spacer.cotzRefresh = function(control)
					control:SetTall(ix.cotzUI.Scale(1))
					control:DockMargin(0, ix.cotzUI.Scale(16), 0, ix.cotzUI.Scale(12))
				end
				spacer:cotzRefresh()
				spacer.Paint = function(_, width, height)
					surface.SetDrawColor(ix.cotzUI.colors.border)
					surface.DrawRect(0, 0, width, height)
				end

				local progressionTitle = card:Add("DLabel")
				progressionTitle:SetWrap(true)
				progressionTitle:SetFont("cotzUILabel")
				progressionTitle:SetTextColor(ix.cotzUI.colors.text)
				progressionTitle:SetText(definition.name)
				progressionTitle:Dock(TOP)
				progressionTitle:SetAutoStretchVertical(true)

				if definition.BuildResponse then
					local descriptionText =
						ix.progression.DescribeTask(definition, definition.keyNpc, progressionStatus, character)
					searchText[#searchText + 1] = descriptionText
					local heading = definition.name .. "\n"
					if descriptionText:sub(1, #heading) == heading then
						descriptionText = descriptionText:sub(#heading + 1):gsub("^\n+", "")
					end
					local progressionDescription = card:Add("DLabel")
					progressionDescription:SetWrap(true)
					progressionDescription:SetFont("cotzUISmall")
					progressionDescription:SetTextColor(ix.cotzUI.colors.text)
					progressionDescription:SetText(descriptionText)
					progressionDescription:Dock(TOP)
					progressionDescription:DockMargin(0, 16, 0, 0)
					progressionDescription:SetAutoStretchVertical(true)
				end
			end

			local status
			if #requests == 0 then
				if #ix.progression.GetActiveProgressions(character, npcIdentifier) > 0 then
					status = "Ask this contact about their next request."
				else
					status = ix.townNPCs:DescribeBlockedProgression(character, ix.townNPCs.byName[npcIdentifier])
				end
			end
			if status then
				searchText[#searchText + 1] = status
				local label = card:Add("DLabel")
				label:SetFont("cotzUISmall")
				label:SetTextColor(ix.cotzUI.colors.muted)
				label:SetWrap(true)
				label:SetText(status)
				label:Dock(TOP)
				label:SetAutoStretchVertical(true)
			end

			if #requests == 0 and #capacityText == 0 and earned == "" and not status then
				card:Remove()
			else
				cards[#cards + 1] = {panel = card, text = string.lower(table.concat(searchText, "\n"))}
			end
		end

		local noResults = scroll:Add("DLabel")
		noResults:Dock(TOP)
		noResults:DockMargin(0, ix.cotzUI.Scale(16), 0, 0)
		noResults:SetFont("cotzUISmall")
		noResults:SetTextColor(ix.cotzUI.colors.muted)
		noResults:SetText("No matching progression found.")
		noResults:SetWrap(true)
		noResults:SetAutoStretchVertical(true)
		noResults:SetVisible(false)
		search.OnValueChange = function(_, value)
			local query = string.lower(string.Trim(value))
			local matches = 0
			for _, entry in ipairs(cards) do
				local visible = query == "" or string.find(entry.text, query, 1, true) ~= nil
				entry.panel:SetVisible(visible)
				if visible then matches = matches + 1 end
			end
			noResults:SetVisible(query ~= "" and matches == 0)
			scroll:GetVBar():SetScroll(0)
			scroll:GetCanvas():InvalidateLayout(true)
			scroll:InvalidateLayout(true)
		end
	end
end
