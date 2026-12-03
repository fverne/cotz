function CustomizableWeaponry.InitPostEntity()
	local ply = LocalPlayer()

	CustomizableWeaponry.initCWVariables(ply)
end

hook.Add("InitPostEntity", "CustomizableWeaponry.InitPostEntity", CustomizableWeaponry.InitPostEntity)

local function restoreHandsParent(hands, viewModel)
	local cwParent = hands.cotzCWViewModel
	if not cwParent or not IsValid(viewModel) then return end

	local parent = hands:GetParent()
	if parent == cwParent or not IsValid(parent) then
		hands:SetParent(viewModel)
		hands:InvalidateBoneCache()
	end

	hands.cotzCWViewModel = nil
end

-- Base checks for a valid parent before running the player-hands hooks.
hook.Add("PreDrawViewModel", "cotz/cw/repair-hands-parent", function(viewModel, client)
	local hands = client:GetHands()
	if IsValid(hands) then
		restoreHandsParent(hands, viewModel)
	end
end)

function CustomizableWeaponry.PreDrawPlayerHands(hands, viewModel, client, weapon)
	if not IsValid(weapon) or not weapon.CW20Weapon or not IsValid(weapon.CW_VM) then
		restoreHandsParent(hands, viewModel)
		return
	end

	local parent = weapon.CW_VM
	hands.cotzCWViewModel = parent
	if hands:GetParent() == parent then return end

	hands:SetParent(parent)
	hands:AddEffects(EF_BONEMERGE)
	hands:InvalidateBoneCache()
end

hook.Add("PreDrawPlayerHands", "CustomizableWeaponry.PreDrawPlayerHands", CustomizableWeaponry.PreDrawPlayerHands)
hook.Add("PostDrawPlayerHands", "cotz/cw/restore-hands-parent", restoreHandsParent)
