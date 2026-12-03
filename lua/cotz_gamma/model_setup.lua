AddCSLuaFile("cotz_gamma/model_variants.lua")

local VARIANTS = include("cotz_gamma/model_variants.lua")

return function(weapon, slug)
	local variant = VARIANTS.models[slug] or {}
	weapon.ViewModel = variant.view or ("models/cotz/gamma/view/c_" .. slug .. ".mdl")
	weapon.WorldModel = variant.world or ("models/cotz/gamma/world/w_" .. slug .. ".mdl")
	weapon.CotzViewModelSkin = variant.viewSkin
	weapon.CotzWorldModelSkin = variant.worldSkin
end
