local DEFAULT_HANDS_MODEL = "models/cotz/gamma/hands/pm_no_outfit.mdl"
local GAMMA_WEAPONS = {
	cw_cotz_gamma_kiparis = true,
	cw_cotz_gamma_pm = true,
	cw_cotz_gamma_toz106 = true,
	cw_cotz_gamma_vityaz = true,
}
local installedModels = {}
local gammaHands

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

local function getPlayerColor()
	return LocalPlayer():GetPlayerColor()
end

-- A client-only model wears the GAMMA rig, so the player's networked hands entity always keeps the model and
-- skin the server set. Swapping that entity's model in and out left the next standard viewmodel, such as
-- ix_hands, with mangled arms.
local function getHandsModel(model)
	if not IsValid(gammaHands) then
		gammaHands = ClientsideModel(model, RENDERGROUP_VIEWMODEL)
		if not IsValid(gammaHands) then return end

		gammaHands:SetNoDraw(true)
		gammaHands.GetPlayerColor = getPlayerColor
	elseif gammaHands:GetModel() ~= model then
		gammaHands:SetModel(model)
	end

	return gammaHands
end

-- Draws the GAMMA rig in place of the player's hands. Returning true skips the engine's draw of the hands
-- entity and any later hooks for it; the PostDrawPlayerHands hooks still run.
hook.Add("PreDrawPlayerHands", "cotz/gamma-pm/hands", function(_, viewModel, client, weapon)
	if not usesGammaHands(weapon) then return end

	local model, skin = getGammaHands(client)
	local hands = getHandsModel(model)
	if not hands then return end

	local parent = weapon.CW20Weapon and IsValid(weapon.CW_VM) and weapon.CW_VM or viewModel
	if hands:GetParent() ~= parent then
		hands:SetParent(parent)
		hands:AddEffects(EF_BONEMERGE)
	end
	-- The GAMMA rigs have a single body, so only the skin follows the suit finish.
	hands:SetSkin(skin)
	-- CW has already posed its custom viewmodel for this pass.
	hands:InvalidateBoneCache()

	if weapon.ViewModelFlip then render.CullMode(MATERIAL_CULLMODE_CW) end
	hands:DrawModel()
	render.CullMode(MATERIAL_CULLMODE_CCW)

	return true
end)
