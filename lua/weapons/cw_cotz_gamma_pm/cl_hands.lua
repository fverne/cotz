local HANDS_MODEL = "models/cotz/gamma/hands/pm_no_outfit.mdl"
local GAMMA_WEAPONS = {
	cw_cotz_gamma_kiparis = true,
	cw_cotz_gamma_pm = true,
	cw_cotz_gamma_toz106 = true,
	cw_cotz_gamma_vityaz = true,
}

-- Viewmodels animate GAMMA's hand rig; the COTZ arms use different bone frames and distort when bonemerged.
-- Batch-generated SWEPs opt in through CotzGammaHands instead of being listed here.
local function usesGammaHands(weapon)
	return IsValid(weapon) and (weapon.CotzGammaHands or GAMMA_WEAPONS[weapon:GetClass()])
end

hook.Add("PreDrawPlayerHands", "cotz/gamma-pm/hands", function(hands, _, _, weapon)
	local model = hands:GetModel()
	if usesGammaHands(weapon) then
		if model == HANDS_MODEL then return end

		local groups = {}
		for group = 0, hands:GetNumBodyGroups() - 1 do
			groups[group] = hands:GetBodygroup(group)
		end
		hands.cotzGammaPMOriginal = {model = model, skin = hands:GetSkin(), groups = groups}
		hands:SetModel(HANDS_MODEL)
		hands:SetSkin(0)
		hands:SetBodyGroups("0")
		hands:InvalidateBoneCache()
		return
	end

	local original = hands.cotzGammaPMOriginal
	hands.cotzGammaPMOriginal = nil
	if not original or model ~= HANDS_MODEL then return end

	hands:SetModel(original.model)
	hands:SetSkin(original.skin)
	for group, value in pairs(original.groups) do
		hands:SetBodygroup(group, value)
	end
	hands:InvalidateBoneCache()
end)
