local PLUGIN = PLUGIN
PLUGIN.name = "Action Timings"
PLUGIN.author = "El Diablo"
PLUGIN.desc = "Configurable action timings."

ix.config.Add("weaponTimings", 4, "How long it takes to perform weapon actions (Equip, unequip, swap).", nil, {
	data = {min = 0.1, max = 10, decimals = 1},
	category = "Timings"
})
ix.config.Add("gearTimings", 4, "How long it takes to perform gear actions (Equip, unequip, swap).", nil, {
	data = {min = 0.1, max = 10, decimals = 1},
	category = "Timings"
})
ix.config.Add("suitTimings", 6, "How long it takes to perform suit actions (Equip, unequip, swap).", nil, {
	data = {min = 0.1, max = 10, decimals = 1},
	category = "Timings"
})
-- ix.config.Get("weaponTimings", 4)