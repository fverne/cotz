-- Ammunition variants a GAMMA port offers in CW's Ammo slot, in the order COTZ's other weapons list them. A gun
-- gets every variant that CW registers for its calibre (lua/cw/shared/cw_ammo.lua).
-- Dedicated .410 guns already use a specific load and keep their single ammunition.
local VARIANTS = {
	{suffix = "-HP-", attachment = "am_hollowpoint"},
	{suffix = "-AP-", attachment = "am_armorpiercing"},
	{suffix = "-SG-", attachment = "am_slugrounds"},
	{suffix = "-TR-", attachment = "am_trishot"},
	{suffix = "-DT-", attachment = "am_dartrounds"},
	{suffix = "-MG-", attachment = "am_magnumbuck"},
}
local SLOT_OFFSET = {-400, 100}

return function(weapon)
	local ammo = weapon.Primary and weapon.Primary.Ammo
	if not ammo then return end

	local choices = {}
	for _, variant in ipairs(VARIANTS) do
		if CustomizableWeaponry.ammoTypes[ammo .. " " .. variant.suffix] then
			choices[#choices + 1] = variant.attachment
		end
	end
	if #choices == 0 then
		if weapon.Attachments then
			weapon.Attachments["+reload"] = nil
		end
		return
	end

	weapon.Attachments = weapon.Attachments or {}
	weapon.Attachments["+reload"] = {header = "Ammo", offset = SLOT_OFFSET, atts = choices}
end
