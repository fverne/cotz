AddCSLuaFile("cotz/attachment_registry.lua")

local REGISTRY = include("cotz/attachment_registry.lua")

-- Source registrations supply the reticles, zoom and callbacks used by the existing mounts.
for id, definition in SortedPairs(REGISTRY.attachments) do
	local source = CustomizableWeaponry:findAttachment(definition.source)
	if source then
		local attachment = table.Copy(source)
		attachment.name = id
		attachment.displayName = definition.name
		attachment.displayNameShort = definition.name
		attachment.cotzSource = source.name
		if CLIENT and definition.slot == 5 then
			attachment.attachFunc = function(weapon)
				weapon:SetCotzCantedSight(id)
			end
		end
		CustomizableWeaponry:registerAttachment(attachment)
	end
end
