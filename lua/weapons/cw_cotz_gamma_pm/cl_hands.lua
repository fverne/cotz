local DEFAULT_HANDS_MODEL = "models/cotz/gamma/hands/pm_no_outfit.mdl"
local GAMMA_WEAPONS = {
	cw_cotz_gamma_kiparis = true,
	cw_cotz_gamma_pm = true,
	cw_cotz_gamma_toz106 = true,
	cw_cotz_gamma_vityaz = true,
}
local installedModels = {}

-- Viewmodels animate GAMMA's hand rig; the hands the server sets use the older c_arms bone frames and distort
-- when bonemerged onto it.
-- Batch-generated SWEPs opt in through CotzGammaHands instead of being listed here.
local function usesGammaHands(weapon)
	return IsValid(weapon) and (weapon.CotzGammaHands or GAMMA_WEAPONS[weapon:GetClass()])
end

local function isInstalled(model)
	if installedModels[model] == nil then
		installedModels[model] = file.Exists(model, "GAME")
	end

	return installedModels[model]
end

-- The server names the hands that match the player's suit. Without a schema or with older GAMMA content,
-- the guns keep the sweater arms.
local function getGammaHands(client)
	local model = client:GetNWString("cotz/gamma/hands", "")
	if model == "" or not isInstalled(model) then return DEFAULT_HANDS_MODEL, 0 end

	return model, client:GetNWInt("cotz/gamma/hands-skin", 0)
end

local function setHandsModel(hands, model)
	hands:SetModel(model)
	hands:InvalidateBoneCache()
end

-- The GAMMA skin is only set while the hands draw. Outside that the entity keeps the skin the server sent, so
-- a repaint made while a GAMMA gun is held is never overwritten by a remembered value.
local function restoreSuitSkin(hands)
	if hands.cotzSuitSkin == nil then return end

	hands:SetSkin(hands.cotzSuitSkin)
	hands.cotzSuitSkin = nil
end

local function restoreHandsModel(hands)
	local swap = hands.cotzGammaSwap
	hands.cotzGammaSwap = nil
	if swap and hands:GetModel() == swap.applied then
		setHandsModel(hands, swap.original)
	end
end

hook.Add("PreDrawViewModel", "cotz/gamma-pm/restore-hands-rig", function(_, client, weapon)
	if usesGammaHands(weapon) then return end

	local hands = client:GetHands()
	if not IsValid(hands) or not hands.cotzGammaSwap then return end

	restoreSuitSkin(hands)
	restoreHandsModel(hands)
end)

-- The GAMMA rigs have a single body, so the engine draws it for any bodygroup value the suit hands use.
hook.Add("PreDrawPlayerHands", "cotz/gamma-pm/hands", function(hands, _, client, weapon)
	restoreSuitSkin(hands)

	local model = hands:GetModel()
	local swap = hands.cotzGammaSwap
	-- A different model means the server has set new hands since the last swap.
	local isSwapped = swap ~= nil and swap.applied == model

	if usesGammaHands(weapon) then
		local target, skin = getGammaHands(client)
		if model ~= target then
			hands.cotzGammaSwap = {original = isSwapped and swap.original or model, applied = target}
			setHandsModel(hands, target)
		end

		hands.cotzSuitSkin = hands:GetSkin()
		hands:SetSkin(skin)

		return
	end

	restoreHandsModel(hands)
end)

hook.Add("PostDrawPlayerHands", "cotz/gamma-pm/suit-skin", function(hands)
	restoreSuitSkin(hands)
end)
