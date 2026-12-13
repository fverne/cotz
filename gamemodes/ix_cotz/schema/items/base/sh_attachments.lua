ITEM.name = "Attachment"
ITEM.description = "An attachment."
ITEM.category = "Attachments"
ITEM.model = "models/props/cs_office/Cardboard_box02.mdl"

ITEM.width = 1
ITEM.height = 1
ITEM.price = 0

ITEM.attachName = "namegoeshere"
ITEM.upgradeIcon = Material("cotz/gamma_icons/customize.png")

ITEM.weight = 0

function ITEM:PrepareInventoryItemData(data)
	if not self.legacyAttachmentSize then return data end

	data = table.Copy(data)
	data.attachmentFootprint = true
	return data
end

-- Read by ix.item.New's footprint lookup (schema/libs/sh_item.lua); nil keeps the definition's size.
function ITEM:GetInventoryFootprint()
	local data = self.data or {}
	local migrated = data.cotzAttachmentFootprint
	if migrated then return migrated[1], migrated[2] end

	local legacy = self.legacyAttachmentSize
	if legacy and not data.attachmentFootprint then return legacy[1], legacy[2] end
end

function ITEM:GetDescription()
	local description = self:GetData("description", self.description)
	if self.entity or not self.longdesc or self.longdesc == "" then return description end

	return description .. "\n\n" .. self.longdesc
end

function ITEM:PopulateTooltip(tooltip)
	if not self.entity then
		ix.util.PropertyDesc(tooltip, "Weapon Attachment", Color(64, 224, 208))
	end

	if self.PopulateTooltipIndividual then
		self:PopulateTooltipIndividual(tooltip)
	end
end

function ITEM:GetAttachmentInstallError(target)
	if not target or not target.isWeapon or not target.canAttach then
		return "No compatible weapon selected."
	end

	if not table.HasValue(target.validAttachments, self.attachName) then
		return target.name .. " does not support this attachment."
	end

	for _, id in ipairs(target:GetData("attachments", {})) do
		local definition = ix.weapontables.attachments[id]
		if id == self.attachName or definition and definition.slot == self.attachSlot then
			return "Weapon already has an attachment of this type installed."
		end
	end
end

local function getInstallInventory(item)
	local client = item.player
	local character = IsValid(client) and client:GetCharacter()
	local inventory = character and character:GetInventory()
	if inventory and not IsValid(item.entity) and item.invID == inventory:GetID() then
		return inventory
	end
end

ITEM.functions.use = {
	name = "Install",
	tip = "useTip",
	icon = "cotz/gamma_icons/attach.png",
	isMulti = true,
	multiOptions = function(item, client)
		local targets = {}
		local character = client:GetCharacter()
		local inventory = character and character:GetInventory()
		if not inventory then return targets end

		for _, weapon in pairs(inventory:GetItems()) do
			if not item:GetAttachmentInstallError(weapon) then
				targets[#targets + 1] = {name = L(weapon.name), data = {weapon:GetID()}}
			end
		end

		return targets
	end,
	OnCanRun = function(item)
		return getInstallInventory(item) ~= nil
	end,
	OnRun = function(item, data)
		local inventory = getInstallInventory(item)
		if not inventory or inventory:GetItemByID(item.id) ~= item then return false end

		local client = item.player
		local target = istable(data) and isnumber(data[1]) and inventory:GetItemByID(data[1])
		local reason = item:GetAttachmentInstallError(target)
		if reason then
			client:Notify(reason)
			return false
		end

		ix.weight.Update(client:GetCharacter())
		local attachments = table.Copy(target:GetData("attachments", {}))
		attachments[#attachments + 1] = item.attachName
		target:SetData("attachments", attachments)
		client:Notify("Installed " .. item.name .. " on " .. target.name)

		local weapon = client:GetWeapon(target.class)
		if IsValid(weapon) and weapon.ixItem == target then
			weapon:attachSpecificAttachment(item.attachName)
		end

		return true
	end,
}
