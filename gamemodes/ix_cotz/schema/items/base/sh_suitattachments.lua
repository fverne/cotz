ITEM.name = "Attachment"
ITEM.description = "An attachment."
ITEM.category = "Attachments"
ITEM.model = "models/props/cs_office/Cardboard_box02.mdl"

ITEM.width = 1
ITEM.height = 1
ITEM.price = 0

ITEM.attachName = "namegoeshere"

ITEM.weight = 0

if CLIENT then
	local BAR_TEXTURE = Material("cotz/panels/hp1.png", "noclamp smooth")
	local BAR_TRACK = Color(120, 120, 120)
	local BAR_COLORS = {
		Color(255, 120, 120),
		Color(255, 180, 120),
		Color(255, 255, 120),
		Color(180, 255, 120),
		Color(120, 255, 120),
	}
	local BAR_INSET = 5
	local BAR_BOTTOM_OFFSET = 10
	local BAR_WIDTH = 38
	local BAR_HEIGHT = 4.6
	local BAR_TEXTURE_WIDTH = 0.2

	function ITEM:PaintOver(item, width, height)
		if not ix.armortables.IsHide(item.attachName) then return end
		local trackWidth = math.min(BAR_WIDTH, width - BAR_INSET * 2)
		if trackWidth <= 0 or height < BAR_BOTTOM_OFFSET then return end

		local y = height - BAR_BOTTOM_OFFSET
		surface.SetMaterial(BAR_TEXTURE)
		surface.SetDrawColor(BAR_TRACK)
		surface.DrawTexturedRectUV(BAR_INSET, y, trackWidth, BAR_HEIGHT, 0, 0, BAR_TEXTURE_WIDTH, 1)

		local effectiveness = ix.armortables.NormalizeHideEffectiveness(item:GetData("hideEffectiveness"))
		if effectiveness == 0 then return end

		local fraction = effectiveness / 100
		local colorIndex = math.min(math.floor(fraction * #BAR_COLORS) + 1, #BAR_COLORS)
		surface.SetDrawColor(BAR_COLORS[colorIndex])
		local fillWidth = trackWidth * fraction
		surface.DrawTexturedRectUV(BAR_INSET, y, fillWidth, BAR_HEIGHT, 0, 0, BAR_TEXTURE_WIDTH * fraction, 1)
	end
end

function ITEM:GetDescription()
	local description = self:GetData("description", self.description)
	if self.entity or not self.longdesc or self.longdesc == "" then return description end

	return description .. "\n\n" .. self.longdesc
end

function ITEM:PopulateTooltip(tooltip)

    if (ix.armortables.attachments[self.attachName]) then
		ix.itemProperties.PopulateProtection(tooltip, self)
		if (!self.entity) then
			if ix.armortables.attachments[self.attachName].slot == "exteriorSlots" then
	        	ix.util.PropertyDesc(tooltip, "Exterior Suit Attachment", Color(64, 224, 208))
			end
			if ix.armortables.attachments[self.attachName].slot == "interiorSlots" then
	        	ix.util.PropertyDesc(tooltip, "Interior Suit Attachment", Color(64, 224, 208))
			end
			if ix.armortables.attachments[self.attachName].slot == "extraSlots" then
	        	ix.util.PropertyDesc(tooltip, "Miscellaneous Suit Attachment", Color(64, 224, 208))
			end
		end
		if ix.armortables.attachments[self.attachName].tooltip then
	        ix.util.PropertyDesc(tooltip, ix.armortables.attachments[self.attachName].tooltip, Color(64, 224, 208))
		end
		
	end


    if (self.PopulateTooltipIndividual) then
      self:PopulateTooltipIndividual(tooltip)
    end
end

local function getInstallInventory(item)
	local client = item.player
	if IsValid(item.entity) or not IsValid(client) then return end
	local character = client:GetCharacter()
	local inventory = character and character:GetInventory()
	if inventory and item.invID == inventory:GetID() then return inventory end
end

local INSTALL_COOLDOWN = 0.25

ITEM.functions.use = {
	name = "Install",
	tip = "useTip",
	icon = "icon16/stalker_grey/attach.png",
	isMulti = true,
	multiOptions = function(item, client)
		local targets = {}
		local character = client:GetCharacter()
		local inventory = character and character:GetInventory()
		local attachment = ix.armortables.attachments[item.attachName]
		if not inventory or not attachment then return targets end

		for _, suit in pairs(inventory:GetItems()) do
			if suit.isBodyArmor and suit.GetMiscSlotLimit and suit:GetMiscSlotLimit(attachment.slot) > 0 then
				targets[#targets + 1] = {
					name = L(suit.name),
					data = {suit:GetID()},
				}
			end
		end

		return targets
	end,
	OnCanRun = function(item)
		return getInstallInventory(item) ~= nil
	end,
	OnRun = function(item, data)
		local inventory = getInstallInventory(item)
		if not inventory or type(data) ~= "table" or type(data[1]) ~= "number" then return false end
		local client = item.player
		local now = CurTime()
		if now < (client.cotzNextSuitAttachmentInstall or 0) then return false end
		client.cotzNextSuitAttachmentInstall = now + INSTALL_COOLDOWN

		local items = inventory:GetItems()
		local target = items[data[1]]
		if items[item:GetID()] ~= item or not target or not target.isBodyArmor
			or not target.GetMiscSlotLimit then return false end

		local attachment = ix.armortables.attachments[item.attachName]
		if not attachment then return false end
		local attachments = table.Copy(target:GetData("attachments", target.miscSlots))
		local slot = attachments[attachment.slot]
		if not slot or #slot >= target:GetMiscSlotLimit(attachment.slot) then
			client:Notify("The armor has no free attachment slots.")

			return false
		end

		local entry = item.attachName
		if ix.armortables.IsHide(entry) then
			entry = {
				id = entry,
				hideEffectiveness = ix.armortables.NormalizeHideEffectiveness(item:GetData("hideEffectiveness")),
			}
		end
		local _, scale = ix.armortables.GetAttachment(entry)
		if attachment.onAttach then attachment.onAttach(client, target, scale) end
		table.insert(slot, entry)
		target:SetData("attachments", attachments)
		client:Notify("Installed " .. item.name .. " on " .. target.name)
		client:RecalculateResistances()
		ix.weight.Update(client:GetCharacter())

		return true
	end,
}

hook.Add("PlayerPostThink", "ixSuitAttachThink", function(client)
	if CLIENT then return end
	if (client.nextsuitthink or 0) > CurTime() then return end
	if (!client:GetChar()) then return end

	client.nextsuitthink = CurTime()+5
	local armor = client:getEquippedBodyArmor()
	if (!armor) then return end

	for _, v in pairs(armor:GetData("attachments", armor.miscSlots)) do
		for _, entry in pairs(v) do
			local attachment, scale = ix.armortables.GetAttachment(entry)
			if attachment and attachment.onThink then attachment.onThink(client, scale) end
		end
	end
end)
