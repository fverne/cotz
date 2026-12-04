AddCSLuaFile("cotz_gamma/model_variants.lua")
AddCSLuaFile("cotz_gamma/draw_ready_times.lua")

local VARIANTS = include("cotz_gamma/model_variants.lua")
local DRAW_READY_TIMES = include("cotz_gamma/draw_ready_times.lua")

return function(weapon, slug)
	local variant = VARIANTS.models[slug] or {}
	weapon.ViewModel = variant.view or ("models/cotz/gamma/view/c_" .. slug .. ".mdl")
	weapon.WorldModel = variant.world or ("models/cotz/gamma/world/w_" .. slug .. ".mdl")
	weapon.CotzViewModelSkin = variant.viewSkin
	weapon.CotzWorldModelSkin = variant.worldSkin
	weapon.DeployReadyTimes = DRAW_READY_TIMES[weapon.ViewModel]
end
