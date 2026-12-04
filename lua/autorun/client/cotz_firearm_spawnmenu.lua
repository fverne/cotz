local firearmMenu = include("cotz/firearm_spawnmenu.lua")

hook.Add("PreReloadToolsMenu", "cotz/firearms/spawn-menu", function()
	local managed = {}
	for _, item in pairs(ix and ix.item and ix.item.list or {}) do
		if item.class and item.weaponCategory and not item.noBusiness then
			managed[item.class] = true
		end
	end

	local entries = list.GetForEdit("Weapon")
	local candidates = {}
	for class, entry in pairs(entries) do
		local registered = weapons.GetStored(class)
		if registered and registered.Spawnable then
			local weapon = weapons.Get(class)
			local category = firearmMenu.GetCategory(weapon, class)
			if category and weapon.WorldModel and weapon.WorldModel ~= "" then
				entry.Category = category
				candidates[#candidates + 1] = {id = class, entry = entry, weapon = weapon, model = weapon.WorldModel}
			end
		end
	end

	table.sort(candidates, function(first, second)
		local firstAdmin, secondAdmin = first.entry.AdminOnly == true, second.entry.AdminOnly == true
		if firstAdmin ~= secondAdmin then return not firstAdmin end
		if managed[first.id] ~= managed[second.id] then return managed[first.id] == true end

		return first.id < second.id
	end)

	local hidden = firearmMenu.FindDuplicates(candidates)
	for _, candidate in ipairs(candidates) do
		candidate.entry.Spawnable = not hidden[candidate.id]
	end
end)
