ITEM.name = "Armor"
ITEM.description = "An Armor Base."
ITEM.category = "Armor"
ITEM.model = "models/Gibs/HGIBS.mdl"
ITEM.longdesc = "Dust settles into every seam after a long journey. Patches and adjusted straps tell more about"
	.. " life in the field than a clean supply label ever could."

ITEM.width = 1
ITEM.height = 1
ITEM.price = 0
ITEM.suitVariant = "default"

ITEM.outfitCategory = "model"
ITEM.isBodyArmor = true
ITEM.skincustom = {}
ITEM.bgcustom = {}

ITEM.br = 0
ITEM.fbr = 0
ITEM.sr = 0
ITEM.fsr = 0
ITEM.ar = 0
ITEM.far = 0
ITEM.pr = 0
ITEM.fpr = 0
ITEM.flatRadProt = 0
ITEM.radProt = 0

ITEM.equipIcon = ix.util.GetMaterial("cotz/gamma_icons/equip.png")

ITEM.canRepair = true

ITEM.weight = 0

ITEM.exteriorSlots = 0
ITEM.interiorSlots = 0
ITEM.extraSlots = 0

ITEM.miscSlots = {
	["exteriorSlots"] = {},
	["interiorSlots"] = {},
	["extraSlots"] = {},
}

--[[
-- This will change the player's model completely.
ITEM.newModel = "models/manhack.mdl"
-- The factory finish (skin) applied with the model. Keep in mind it starts at 0.
ITEM.newSkin = 1
-- Finishes Technut may apply; each must be a skin of ITEM.newModel.
ITEM.skincustom = ix.suitAppearance.SkinOptions(0, 4)

-- This will apply body groups by name on ITEM.newModel.
ITEM.bodyGroups = {
	["blade"] = 1,
	["bladeblur"] = 1
}

-- Adds the Lift Hood action, toggling this bodygroup between its down and up values.
ITEM.hoodBodygroup = {name = "Neck", down = 0, up = 1}
]]--

-- Services charge this per missing durability point and double it, so a full repair costs
-- `fullRepairCost` before discounts. It is set on each definition, apart from the purchase price.
function ITEM:GetRepairCost()
	if self.fullRepairCost then return self.fullRepairCost / 200 end

	return math.pow(self.price, 1/3)
end

function ITEM:GetDefinitionSlots()
	return {
		["exteriorSlots"] = self.exteriorSlots,
		["interiorSlots"] = self.interiorSlots,
		["extraSlots"] = self.extraSlots,
	}
end

-- The limit saved on this suit, which installing attachments checks. It follows the definition only
-- when the suit is created or equipped again.
function ITEM:GetMiscSlotLimit(slot)
	local saved = self:GetData("maxMiscSlots")

	return saved and saved[slot] or self[slot] or 0
end

function ITEM:RefreshMiscSlotLimits()
	self:SetData("maxMiscSlots", self:GetDefinitionSlots())
end

ITEM.functions.InstallFilter = {
	name = "Swap Gas Tank",
	icon = "cotz/gamma_icons/attach.png",
	isMulti = true,
	multiOptions = function(item, client)
		return ix.util.GetGasmaskFilterOptions(item, client)
	end,
	OnCanRun = function(item)
		return item.isAirTank == true and #ix.util.GetGasmaskFilterOptions(item, item.player) > 0
	end,
	OnRun = function(item, data)
		ix.util.InstallGasmaskFilter(item, item.player, data)

		return false
	end,
}

function ITEM:GetFilterCondition()
	return ix.util.GetGasmaskFilterCondition(self)
end

function ITEM:GetFilterScale()
	if not self.filterType then return 1 end
	if self.isAirTank then return (self:GetFilterCondition() or 0) > 0 and 1 or 0 end

	return math.Clamp((self:GetFilterCondition() or 0) / 20, 0, 1)
end

function ITEM:GetFlatRadProt()
	if not self.isAirTank then return self.flatRadProt end
	local durabilityScale = math.Clamp(self:GetData("durability", 100) / 80, 0, 1)

	return self.flatRadProt * durabilityScale * self:GetFilterScale()
end

-- Suit weights include the standard tank; a different installed size adds or removes only the difference.
function ITEM:GetAirTankWeightOffset()
	if not self.isAirTank or self:GetFilterCondition() == false then return 0 end
	local standard = ix.item.list["gasmask_filter_" .. self.filterType]
	local installed = ix.item.list[ix.util.GetInstalledFilterID(self)]
	if not standard or not installed then return 0 end

	return installed.weight - standard.weight
end

function ITEM:GetDescription()
	local description = self:GetData("description", self.description)
	if self.entity or not self.longdesc or self.longdesc == "" then return description end

	return description .. "\n\n" .. self.longdesc
end

-- Inventory drawing
if (CLIENT) then
	local Texture2 = Material("cotz/panels/hp1.png", "noclamp smooth") 

	function ITEM:PaintOver(item, w, h)
		if item.filterType then ix.util.PaintGasmaskFilter(item, w, h) end
		if (item:GetData("equip")) then
			surface.SetDrawColor(ix.cotzIcons.equippedColor)
		else
			surface.SetDrawColor(ix.cotzIcons.unequippedColor)
		end

		surface.SetMaterial(item.equipIcon)
		surface.DrawTexturedRect(w-23,h-23,19,19)

		--Less mental way of doing the above:
		local dura = 0
		local wear = 0

		if (item:GetData("durability")) then
			dura = item:GetData("durability",0)
		end

		//durability
		surface.SetMaterial(Texture2)
		surface.SetDrawColor(Color(120, 120, 120, 255))
		surface.DrawTexturedRectUV(5, h - 10, 38, 4.6, 0, 0, 0.2, 1)

		surface.SetMaterial(Texture2)
		if (dura >= 80) then 
			surface.SetDrawColor(Color(120, 255, 120, 255))
		elseif (dura >= 60) then 
			surface.SetDrawColor(Color(180, 255, 120, 255))
		elseif (dura >= 40) then 
			surface.SetDrawColor(Color(255, 255, 120, 255))
		elseif (dura >= 20) then 
			surface.SetDrawColor(Color(255, 180, 120, 255))
		elseif (dura > 0) then 
			surface.SetDrawColor(Color(255, 120, 120, 255))	
		end
		surface.DrawTexturedRectUV(5, h - 10, math.Clamp(dura/100, 0, 1)*38, 4.6, 0, 0, math.Clamp(dura/100, 0, 1)*0.2, 1)

	end

	function ITEM:PopulateTooltip(tooltip)
		if !self.entity then
			ix.util.DrawSuitResistances(tooltip, self)

			if self:GetMiscSlotLimit("exteriorSlots") > 0 then
				local attachmenttitle = tooltip:AddRow("attachments1")
				attachmenttitle.cotzDetail = true
				attachmenttitle:SetText("\nExterior Attachments: ")
				attachmenttitle:SizeToContents()

				local lastrow = attachmenttitle

				local attachmentdata = self:GetData("attachments", self.miscSlots)["exteriorSlots"]
				for i = 1, self:GetMiscSlotLimit("exteriorSlots") do
					local attachmenttmp = tooltip:AddRowAfter("attachments1", "attachment1"..i)
					attachmenttmp.cotzDetail = true
					local attachmentstr = "  ⬜ None"
					attachmenttmp:SetTextColor(Color(120,120,120))
					if(attachmentdata[i]) then
						attachmentstr = "  ⬛ "
						local attachment = ix.armortables.GetAttachment(attachmentdata[i])
						if not attachment then continue end
						attachmentstr = attachmentstr .. attachment.name
						attachmenttitle.cotzDetail = false
						attachmenttmp.cotzDetail = false
						attachmenttmp:SetTextColor(Color(255,255,255))
					end

					attachmenttmp:SetText(attachmentstr)
					attachmenttmp:SetFont("ixSmallFont")
					attachmenttmp:SizeToContents()

					lastrow = attachmenttmp
				end
			end

			if self:GetMiscSlotLimit("interiorSlots") > 0 then
				local attachmenttitle = tooltip:AddRow("attachments2")
				attachmenttitle.cotzDetail = true
				attachmenttitle:SetText("\nInterior Attachments: ")
				attachmenttitle:SizeToContents()

				local lastrow = attachmenttitle

				local attachmentdata = self:GetData("attachments", self.miscSlots)["interiorSlots"]
				for i = 1, self:GetMiscSlotLimit("interiorSlots") do
					local attachmenttmp = tooltip:AddRowAfter("attachments2", "attachment2"..i)
					attachmenttmp.cotzDetail = true
					local attachmentstr = "  ⬜ None"
					attachmenttmp:SetTextColor(Color(120,120,120))
					if(attachmentdata[i]) then
						attachmentstr = "  ⬛ "
						local attachment = ix.armortables.GetAttachment(attachmentdata[i])
						if not attachment then continue end
						attachmentstr = attachmentstr .. attachment.name
						attachmenttitle.cotzDetail = false
						attachmenttmp.cotzDetail = false
						attachmenttmp:SetTextColor(Color(255,255,255))
					end

					attachmenttmp:SetText(attachmentstr)
					attachmenttmp:SetFont("ixSmallFont")
					attachmenttmp:SizeToContents()

					lastrow = attachmenttmp
				end
			end

			if self:GetMiscSlotLimit("extraSlots") > 0 then
				local attachmenttitle = tooltip:AddRow("attachments3")
				attachmenttitle.cotzDetail = true
				attachmenttitle:SetText("\nMiscellaneous Attachments: ")
				attachmenttitle:SizeToContents()

				local lastrow = attachmenttitle

				local attachmentdata = self:GetData("attachments", self.miscSlots)["extraSlots"]
				for i = 1, self:GetMiscSlotLimit("extraSlots") do
					local attachmenttmp = tooltip:AddRowAfter("attachments3", "attachment3"..i)
					attachmenttmp.cotzDetail = true
					local attachmentstr = "  ⬜ None"
					attachmenttmp:SetTextColor(Color(120,120,120))
					if(attachmentdata[i]) then
						attachmentstr = "  ⬛ "
						local attachment = ix.armortables.GetAttachment(attachmentdata[i])
						if not attachment then continue end
						attachmentstr = attachmentstr .. attachment.name
						attachmenttitle.cotzDetail = false
						attachmenttmp.cotzDetail = false
						attachmenttmp:SetTextColor(Color(255,255,255))
					end

					attachmenttmp:SetText(attachmentstr)
					attachmenttmp:SetFont("ixSmallFont")
					attachmenttmp:SizeToContents()

					lastrow = attachmenttmp
				end
			end
			
			if self.newModel then
				local skintitle = tooltip:AddRow("skintitle")
				skintitle.cotzDetail = true
				skintitle:SetText("\nCurrent skin: " .. ix.suitAppearance.GetSkin(self))
				skintitle:SizeToContents()
			end

			if self.filterType then ix.util.PopulateGasmaskFilterTooltip(tooltip, self) end

			if self.meleeDamageBonus then
				local bonus = ix.itemProperties.Format("impact", self.meleeDamageBonus)
				ix.util.PropertyDesc(tooltip, "Melee damage +" .. bonus .. ". Melee hits cost no stamina.",
					Color(64, 224, 208))
			end


			ix.util.PropertyDesc2(tooltip, "Protective Suit", ix.cotzIcons.propertyColor, ix.util.GetMaterial("cotz/gamma_icons/equip.png"))

			if self.isGasmask then
				ix.util.PropertyDesc2(tooltip, "Gasmask", ix.cotzIcons.propertyColor, ix.util.GetMaterial("cotz/gamma_icons/equip.png"))
	        end
	        
	        if self.isHelmet then
				ix.util.PropertyDesc2(tooltip, "Helmet", ix.cotzIcons.propertyColor, ix.util.GetMaterial("cotz/gamma_icons/equip.png"))
	        end

			if self.isBackpack then
				ix.util.PropertyDesc2(tooltip, "Backpack", ix.cotzIcons.propertyColor, ix.util.GetMaterial("cotz/gamma_icons/equip.png"))
	        end
	        if self.isExoskeleton then
				ix.util.PropertyDesc2(tooltip, "Exoskeleton", ix.cotzIcons.propertyColor, ix.util.GetMaterial("cotz/gamma_icons/equip.png"))
	        end
	        if (self.PopulateTooltipIndividual) then
		      self:PopulateTooltipIndividual(tooltip)
		    end
		end

		tooltip:SizeToContents()
	end
end

function ITEM:RemoveOutfit(client)
	local character = client:GetCharacter()
	local bgroups = {}

	client:RemovePart(self.uniqueID)

	self:SetData("equip", false)
	if (character:GetData("oldModel" .. self.outfitCategory)) then
		character:SetModel(character:GetData("oldModel" .. self.outfitCategory))
		character:SetData("oldModel" .. self.outfitCategory, nil)
		client:ResetBodygroups()
	end

	if (self.newSkin) then
		if (character:GetData("oldSkin" .. self.outfitCategory)) then
			client:SetSkin(character:GetData("oldSkin" .. self.outfitCategory))
			character:SetData("oldSkin" .. self.outfitCategory, nil)
		else
			client:SetSkin(0)
		end
	end

	for k, _ in pairs(self.bodyGroups or {}) do
		local index = client:FindBodygroupByName(k)

		if (index > -1) then
			client:SetBodygroup(index, 0)

			local groups = character:GetData("groups", {})

			if (groups[index]) then
				groups[index] = nil
				character:SetData("groups", groups)
			end
		end
	end

	for k, v in pairs( self:GetData("origgroups", {})) do
		self:GetOwner():SetBodygroup( k, v )
		bgroups[k] = v
	end

	self:GetOwner():GetCharacter():SetData("groups", bgroups)
	client:SetupHands()
	ix.plugin.Get("legs"):RefreshLegs(client)
end

function ITEM:OnInstanced()
	if self.filterType then self:GetFilterCondition() end
	self:SetData("durability", 100)
	if self.skyLineVersion then self:SetData("skyLineVersion", self.skyLineVersion) end

	self:RefreshMiscSlotLimits()

	if !self:GetData("attachments") then
		self:SetData("attachments", {
			["exteriorSlots"] = {},
			["interiorSlots"] = {},
			["extraSlots"] = {},
		})
	end
end

ITEM.functions.zCustomizeSkin = {
	name = "Customize Skin",
	tip = "useTip",
	icon = "cotz/gamma_icons/customize.png",
	isMulti = true,
	multiOptions = function(item, client)
		local targets = {}

		for _, option in ipairs(item.skincustom) do
			table.insert(targets, {
				name = option.name,
				data = {option.skingroup},
			})
		end

		return targets
	end,
	OnCanRun = function(item)
		return (!IsValid(item.entity) and #item.skincustom > 0 and item:GetData("equip") == true and item:GetOwner():GetCharacter():GetInventory():HasItem("paint") and item:GetOwner():GetCharacter():GetFlags("T"))
	end,
	OnRun = function(item, data)
		local skin = istable(data) and data[1]
		if not ix.suitAppearance.IsAllowedSkin(item, skin) then return false end

		ix.suitAppearance.SaveSkin(item, skin)
		ix.suitAppearance.ApplyWorn(item.player, item)

		return false
	end,
}

ITEM.functions.Lift = {
	name = "Lift Hood",
	tip = "equipTip",
	icon = "cotz/gamma_icons/customize.png",
	OnRun = function(item)
		local hood = item.hoodBodygroup
		local index = item.player:FindBodygroupByName(hood.name)
		if index < 0 then return false end

		local lowered = item.player:GetBodygroup(index) ~= hood.up
		item.player:SetBodygroup(index, lowered and hood.up or hood.down)

		return false
	end,
	OnCanRun = function(item)
		return item.hoodBodygroup ~= nil and not IsValid(item.entity) and IsValid(item.player)
			and item:GetData("equip") == true
	end,
}

ITEM:Hook("drop", function(item)
	local client = item.player
	if (item:GetData("equip")) then
		item.player:RecalculateResistances()
		item.player:ReevaluateOverlay()
		item:RemoveOutfit(item:GetOwner())
	end
end)

ITEM.functions.EquipUn = { -- sorry, for name order.
	name = "Take Off",
	tip = "unequipTip",
	icon = "cotz/gamma_icons/unequip.png",
	OnRun = function(item)		
		ix.util.PlayerPerformItemAction(item.player, item, "Taking off...", ix.config.Get("suitTimings", 6), function(ply)
			item:RemoveOutfit(ply)
			ply:RecalculateResistances()
			ply:ReevaluateOverlay()
		end)

		item:OnUnequipped()

		return false
	end,
	OnCanRun = function(item)
		local client = item.player

		return !IsValid(item.entity) and IsValid(client) and item:GetData("equip") == true and
			hook.Run("CanPlayerUnequipItem", client, item) != false and item.invID == item.player:GetCharacter():GetInventory():GetID()
	end
}

ITEM.functions.Equip = {
	name = "Put On",
	tip = "equipTip",
	icon = "cotz/gamma_icons/equip.png",
	OnRun = function(item)
		local client = item.player
		local char = client:GetCharacter()
		local items = char:GetInventory():GetItems()

		for _, v in pairs(items) do
			if (v.id != item.id) then
				local itemTable = ix.item.instances[v.id]

				if (itemTable.isBodyArmor and v.outfitCategory == item.outfitCategory and itemTable:GetData("equip")) then
					item.player:Notify("You're already equipping a suit!")

					return false
				end

				if (v.isHelmet == true and item.isHelmet == true and itemTable:GetData("equip")) then
					item.player:Notify("You are already equipping a helmet!")

					return false
				end

				if (v.isGasmask == true and item.isGasmask == true and itemTable:GetData("equip")) then
					item.player:Notify("You are already equipping a gasmask!")

					return false
				end

				if (v.isBackpack == true and item.isBackpack == true and itemTable:GetData("equip")) then
					item.player:Notify("You are already equipping a backpack!")

					return false
				end
				if (v.isExoskeleton == true and item.isExoskeleton == true and itemTable:GetData("equip")) then
					item.player:Notify("You are already equipping an exoskeleton!")

					return false
				end
			end
		end

		
		ix.util.PlayerPerformItemAction(item.player, item, "Putting on...", ix.config.Get("suitTimings", 6), function(ply)
			if item.invID != ply:GetCharacter():GetInventory():GetID() then return end

			item:SetData("equip", true)
			item:RefreshMiscSlotLimits()
			ply:AddPart(item.uniqueID, item)

			local origbgroups = {}
			for k, v in ipairs(client:GetBodyGroups()) do
				origbgroups[v.id] = client:GetBodygroup(v.id)
			end
			item:SetData("origgroups", origbgroups)

			ply:RecalculateResistances()
			ply:ReevaluateOverlay()
			ix.weight.Update(ply:GetCharacter())
			char:SetData("oldModel" .. item.outfitCategory, char:GetData("oldModel" .. item.outfitCategory, ply:GetModel()))
			char:SetData("oldSkin" .. item.outfitCategory, ply:GetSkin())

			item:OnLoadout()
		end)

		item:OnEquipped()

		return false
	end,
	OnCanRun = function(item)
		local client = item.player

		return !IsValid(item.entity) and IsValid(client) and item:GetData("equip") != true and
			hook.Run("CanPlayerEquipItem", client, item) != false and item.invID == item.player:GetCharacter():GetInventory():GetID()
	end
}

local function getDetachOptions(item)
	local options = {}
	for slot, entries in pairs(item:GetData("attachments", item.miscSlots)) do
		for index, entry in pairs(entries or {}) do
			local attachment = ix.armortables.GetAttachment(entry)
			if attachment then
				local name = attachment.name
				local effectiveness
				if ix.armortables.IsHide(attachment.uID) then
					effectiveness = ix.armortables.NormalizeHideEffectiveness(
						type(entry) == "table" and entry.hideEffectiveness
					)
					name = string.format("%s (%d%%)", name, math.Round(effectiveness))
				end
				options[#options + 1] = {
					name = name:gsub("%%", "%%%%"),
					data = {slot, index, attachment.uID, effectiveness},
				}
			end
		end
	end

	return options
end

ITEM.functions.detach = {
	name = "Detach",
	icon = "cotz/gamma_icons/detach.png",
	isMulti = true,
	multiOptions = getDetachOptions,
	OnCanRun = function(item)
		return not IsValid(item.entity) and #getDetachOptions(item) > 0
	end,
	OnRun = function(item, data)
		if type(data) ~= "table" or type(data[1]) ~= "string" or type(data[2]) ~= "number" then return false end
		local client = item.player
		local character = client:GetCharacter()
		local inventory = character and character:GetInventory()
		if not inventory then return false end

		local attachments = table.Copy(item:GetData("attachments", item.miscSlots))
		local entries = attachments[data[1]]
		local entry = entries and entries[data[2]]
		local attachment, scale = ix.armortables.GetAttachment(entry)
		if not attachment or attachment.uID ~= data[3] then return false end

		local itemData
		if ix.armortables.IsHide(attachment.uID) then
			local effectiveness = ix.armortables.NormalizeHideEffectiveness(
				type(entry) == "table" and entry.hideEffectiveness
			)
			if effectiveness ~= data[4] then return false end
			itemData = {hideEffectiveness = effectiveness}
		end
		if not inventory:Add(attachment.uID, 1, itemData) then
			ix.item.SpawnTemporary(attachment.uID, client:GetItemDropPos(), AngleRand(), itemData)
			client:Notify("No space in your inventory! Items have been dropped.")
		end

		-- Legacy slots stored the full carry bonus in the suit's saved carryinc.
		if attachment.onDetach then attachment.onDetach(client, item, type(entry) == "table" and scale or 1) end
		table.remove(entries, data[2])
		item:SetData("attachments", attachments)
		client:RecalculateResistances()
		ix.weight.Update(character)

		return false
	end,
}

-- Also reapplies the model, so a worn suit follows definition changes after respawns and transfers.
-- Index-based `setBG` data from the legacy models is no longer applied.
function ITEM:OnLoadout()
	if not self:GetData("equip") then return end

	ix.suitAppearance.ApplyWorn(self:GetOwner(), self)
end

function ITEM:CanTransfer(oldInventory, newInventory)
	if (newInventory and self:GetData("equip")) then
		return false
	end

	return true
end

function ITEM:OnRemoved()
	local client = self:GetOwner()
	if (self:GetData("equip")) then
		client:RecalculateResistances()
		client:ReevaluateOverlay()
		self:RemoveOutfit(self:GetOwner())
	end
end

function ITEM:OnEquipped()
	self:GetOwner():EmitSound("stalkersound/inv_slot.mp3", 50, 100, 1)
end

function ITEM:OnUnequipped()
	self:GetOwner():EmitSound("stalkersound/inv_slot.mp3", 50, 100, 1)
end

function ITEM:getBR() 
	local res = 1
	local upgrades = self:GetData("upgrades", {})

	if self:GetData("durability",100) < 80 then
		res = 1 - (self.br * (self:GetData("durability",0)/80))
	else
		res = 1 - self.br
	end
	
	for k,v in pairs(upgrades) do
		if (!ix.armortables.upgrades[v]) then continue end
		if ix.armortables.upgrades[v].br then
			res = res - ix.armortables.upgrades[v].br
		end
	end
	
	--For artifacts, kevlarplates, mutant hides, etc..
	local attachments = self:GetData("attachments", self.miscSlots)
	
	for k,v in pairs(attachments) do
		if !v then
			continue
		end

		for _, attachment in pairs (v) do
			local definition, scale = ix.armortables.GetAttachment(attachment)
			if definition and definition.br then
				res = res * (1 - definition.br * scale)
			end
		end
	end

	return res
end

function ITEM:getFBR() 
	local res = self.fbr
	local upgrades = self:GetData("upgrades", {})

	if self:GetData("durability",100) < 80 then
		res = self.fbr * (self:GetData("durability",0)/80)
	else
		res = self.fbr
	end
	
	for k,v in pairs(upgrades) do
		if (!ix.armortables.upgrades[v]) then continue end
		if ix.armortables.upgrades[v].fbr then
			res = res + ix.armortables.upgrades[v].fbr
		end
	end
	
	return res
end

function ITEM:getSR() 
	local res = 1
	local upgrades = self:GetData("upgrades", {})

	if self:GetData("durability",100) < 80 then
		res = 1 - (self.sr * (self:GetData("durability",0)/80))
	else
		res = 1 - self.sr
	end
	
	for k,v in pairs(upgrades) do
		if (!ix.armortables.upgrades[v]) then continue end
		if ix.armortables.upgrades[v].sr then
			res = res - ix.armortables.upgrades[v].sr
		end
	end
	
	--For artifacts, kevlarplates, mutant hides, etc..
	local attachments = self:GetData("attachments", self.miscSlots)
	
	for k,v in pairs(attachments) do
		if !v then
			continue
		end
		
		for _, attachment in pairs (v) do
			local definition, scale = ix.armortables.GetAttachment(attachment)
			if definition and definition.sr then
				res = res * (1 - definition.sr * scale)
			end
		end
	end

	return res
end

function ITEM:getFSR() 
	local res = self.fsr
	local upgrades = self:GetData("upgrades", {})

	if self:GetData("durability",100) < 80 then
		res = self.fsr * (self:GetData("durability",0)/80)
	else
		res = self.fsr
	end
	
	for k,v in pairs(upgrades) do
		if (!ix.armortables.upgrades[v]) then continue end
		if ix.armortables.upgrades[v].fsr then
			res = res + ix.armortables.upgrades[v].fsr
		end
	end
	
	return res
end

function ITEM:getPR() 
	local res = 1
	local upgrades = self:GetData("upgrades", {})
	
	if self:GetData("durability",100) < 80 then
		res = 1 - (self.pr * (self:GetData("durability",0)/80))
	else
		res = 1 - self.pr
	end

	for k,v in pairs(upgrades) do
		if (!ix.armortables.upgrades[v]) then continue end
		if ix.armortables.upgrades[v].pr then
			res = res - ix.armortables.upgrades[v].pr
		end
	end

	--For artifacts, kevlarplates, mutant hides, etc..
	local attachments = self:GetData("attachments", self.miscSlots)
	
	for k,v in pairs(attachments) do
		if !v then
			continue
		end
		
		for _, attachment in pairs (v) do
			local definition, scale = ix.armortables.GetAttachment(attachment)
			if definition and definition.pr then
				res = res * (1 - definition.pr * scale)
			end
		end
	end

	return res
end

function ITEM:getFPR() 
	local res = self.fpr
	local upgrades = self:GetData("upgrades", {})
	
	for k,v in pairs(upgrades) do
		if (!ix.armortables.upgrades[v]) then continue end
		if ix.armortables.upgrades[v].fpr then
			res = res + ix.armortables.upgrades[v].fpr
		end
	end

	--For artifacts, kevlarplates, mutant hides, etc..
	local attachments = self:GetData("attachments", self.miscSlots)

	for k,v in pairs(attachments) do
		if !v then
			continue
		end
		
		for _, attachment in pairs (v) do
			local definition, scale = ix.armortables.GetAttachment(attachment)
			if definition and definition.fpr then
				res = res + definition.fpr * scale
			end
		end
	end
	
	return res
end

function ITEM:getAR(field)
	field = field or "ar"
	local protection = self[field] or self.ar
	local durabilityScale = math.Clamp(self:GetData("durability", 100) / 80, 0, 1)
	local res = 1 - protection * durabilityScale

	for _, upgradeID in pairs(self:GetData("upgrades", {})) do
		local upgrade = ix.armortables.upgrades[upgradeID]
		if upgrade then res = res - (upgrade[field] or upgrade.ar or 0) end
	end

	for _, slots in pairs(self:GetData("attachments", self.miscSlots)) do
		if slots then
			for _, attachmentID in pairs(slots) do
				local attachment, scale = ix.armortables.GetAttachment(attachmentID)
				if attachment then res = res * (1 - (attachment[field] or attachment.ar or 0) * scale) end
			end
		end
	end

	return res
end

function ITEM:getRadProt()
	local res = 1
	local upgrades = self:GetData("upgrades", {})

	if self:GetData("durability",100) < 80 then
		res = 1 - (self.radProt * (self:GetData("durability",0)/80))
	else
		res = 1 - self.radProt
	end
	
	res = 1 - (1 - res) * self:GetFilterScale()

	for k,v in pairs(upgrades) do
		if (!ix.armortables.upgrades[v]) then continue end
		if ix.armortables.upgrades[v].radProt then
			res = res - ix.armortables.upgrades[v].radProt 
		end
	end
	
	--For artifacts, kevlarplates, mutant hides, etc..
	local attachments = self:GetData("attachments", self.miscSlots)
	
	for k,v in pairs(attachments) do
		if !v then
			continue
		end
		
		for _, attachment in pairs (v) do
			local definition, scale = ix.armortables.GetAttachment(attachment)
			if definition and definition.radProt then
				res = res * (1 - definition.radProt * scale)
			end
		end
	end

	return 1 - res -- this is inverted for radprot!!!
end

function ITEM:getFAR(field)
	field = field or "far"
	local protection = self[field] or self.far
	local res = protection * math.Clamp(self:GetData("durability", 100) / 80, 0, 1)

	for _, upgradeID in pairs(self:GetData("upgrades", {})) do
		local upgrade = ix.armortables.upgrades[upgradeID]
		if upgrade then res = res + (upgrade[field] or upgrade.far or 0) end
	end

	return res
end

function ITEM:GetCarryInc(raw)
	local carry = self:GetData("carryinc") or self.carryinc
	if raw or not carry then return carry end

	-- Show the scaled bonus for legacy legs without rewriting the stored carry total.
	local attachments = self:GetData("attachments", self.miscSlots)
	for _, entry in pairs(attachments.extraSlots or {}) do
		if type(entry) == "string" then
			local definition, scale = ix.armortables.GetAttachment(entry)
			if definition and definition.hideCarry then
				carry = carry - definition.hideCarry * (1 - scale)
			end
		end
	end

	return carry
end

function ITEM:GetWeight()
  local retval = self.weight

  local upgrades = self:GetData("upgrades", {})
	
  for k,v in pairs(upgrades) do
  	if (!ix.armortables.upgrades[v]) then continue end
    if ix.armortables.upgrades[v].weight then
		  retval = retval + ix.armortables.upgrades[v].weight
    end
  end
	
	--For artifacts, kevlarplates, mutant hides, etc..
	local attachments = self:GetData("attachments", self.miscSlots)
	
	for k,v in pairs(attachments) do
		if !v then
			continue
		end
		
		for _, attachment in pairs (v) do
			local definition = ix.armortables.GetAttachment(attachment)
			if definition and definition.weight then
				retval = retval + definition.weight
			end
		end
	end

	retval = retval + self:GetAirTankWeightOffset()

  return retval
end

function ITEM:RunAllAttachmentAttach()
	local attachments = self:GetData("attachments", self.miscSlots)
	
	for k,v in pairs(attachments) do
		if !v then
			continue
		end
		
		for _, attachment in pairs (v) do
			local definition, scale = ix.armortables.GetAttachment(attachment)
			if definition and definition.onAttach then
				definition.onAttach(self:GetOwner(), self, type(attachment) == "table" and scale or 1)
			end
		end
	end
end

function ITEM:RunAllAttachmentDetach()
	local attachments = self:GetData("attachments", self.miscSlots)

	for k,v in pairs(attachments) do
		if !v then
			continue
		end
		
		for _, attachment in pairs (v) do
			local definition, scale = ix.armortables.GetAttachment(attachment)
			if definition and definition.onDetach then
				definition.onDetach(self:GetOwner(), self, type(attachment) == "table" and scale or 1)
			end
		end
	end
end
