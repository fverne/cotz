-- Run from the repository root: luatex --luaonly tests/gamma_hands_spec.lua
local checks = 0
local function check(value, message)
	checks = checks + 1
	assert(value, message)
end

local DEFAULT = "models/cotz/gamma/hands/pm_no_outfit.mdl"
local SUIT = "models/cotz/gamma/hands/military_berill.mdl"
local OTHER = "models/cotz/gamma/hands/freedom_wind.mdl"
local SLEEVES = "models/cotz/gamma/hands_standard/military_berill.mdl"

RENDERGROUP_VIEWMODEL, EF_BONEMERGE = 9, 1
MATERIAL_CULLMODE_CCW, MATERIAL_CULLMODE_CW = 0, 1
local cullMode = MATERIAL_CULLMODE_CCW
render = {CullMode = function(mode) cullMode = mode end}

local hooks = {}
hook = {Add = function(name, _, callback) hooks[name] = callback end}
function IsValid(value) return value ~= nil and value.valid ~= false end
local missing = {}
file = {Exists = function(path) return not missing[path] end}

local function entity(model, skin)
	local object = {model = model, skin = skin or 0, modelWrites = 0, draws = 0, effects = 0}
	function object:GetModel() return self.model end
	function object:SetModel(value)
		self.model = value
		self.modelWrites = self.modelWrites + 1
	end
	function object:GetSkin() return self.skin end
	function object:SetSkin(value) self.skin = value end
	function object:GetParent() return self.parent end
	function object:SetParent(value) self.parent = value end
	function object:AddEffects(value) self.effects = value end
	function object:InvalidateBoneCache() end
	function object:SetNoDraw(value) self.noDraw = value end
	function object:DrawModel()
		self.draws = self.draws + 1
		self.drawnCull = cullMode
	end

	return object
end

local created = {}
function ClientsideModel(model, group)
	local object = entity(model)
	object.group = group
	created[#created + 1] = object

	return object
end

dofile("lua/weapons/cw_cotz_gamma_pm/cl_hands.lua")

-- The player's networked hands entity, as the server set it.
local hands = entity(SLEEVES, 7)
local engineViewModel, customViewModel = {}, {}

local networked, networkedSkin = "", 0
local client = {
	GetHands = function() return hands end,
	GetNWString = function() return networked end,
	GetNWInt = function() return networkedSkin end,
	GetPlayerColor = function() return "colour" end,
}
function LocalPlayer() return client end

local function weapon(class, flag, cw)
	return {
		CotzGammaHands = flag,
		CW20Weapon = cw,
		CW_VM = cw and customViewModel or nil,
		GetClass = function() return class end,
	}
end
local gamma = weapon("cw_cotz_gamma_ak", true, true)
local listed = weapon("cw_cotz_gamma_pm", nil, true)
local fists, other = weapon("ix_hands"), weapon("cw_ak74", nil, true)

local function proxy()
	return created[#created]
end

-- Returns whether the engine still draws the player's own hands entity.
local function draw(held)
	return hooks.PreDrawPlayerHands(hands, engineViewModel, client, held) == nil
end

local function serverHandsKept()
	return hands.model == SLEEVES and hands.skin == 7 and hands.modelWrites == 0 and hands.parent == nil
end

check(hooks.PreDrawViewModel == nil and hooks.PostDrawPlayerHands == nil,
	"nothing needs restoring outside the GAMMA draw")
check(draw(other) and #created == 0, "other guns draw the server's hands")
check(draw(fists) and #created == 0, "ix_hands draws the server's hands")

check(not draw(gamma), "a GAMMA gun replaces the engine's draw of the hands entity")
local gammaHands = proxy()
check(#created == 1 and gammaHands.model == DEFAULT and gammaHands.skin == 0,
	"an empty selection uses the sweater arms")
check(gammaHands.group == RENDERGROUP_VIEWMODEL and gammaHands.noDraw and gammaHands.draws == 1,
	"the GAMMA hands are drawn only from the hands hook")
check(gammaHands.parent == customViewModel and gammaHands.effects == EF_BONEMERGE,
	"CW guns bonemerge the GAMMA hands onto their custom viewmodel")
check(gammaHands:GetPlayerColor() == "colour", "the GAMMA hands take the player's colour")
check(serverHandsKept(), "the player's hands entity is left as the server set it")

check(draw(fists) and gammaHands.draws == 1, "switching to ix_hands draws the server's hands again")
check(serverHandsKept(), "ix_hands inherits no GAMMA model, skin or parent")

networked, networkedSkin = SUIT, 3
check(not draw(listed) and gammaHands.model == SUIT and gammaHands.skin == 3,
	"listed GAMMA guns wear the suit's hands and finish")
local writes = gammaHands.modelWrites
networkedSkin = 5
draw(gamma)
check(gammaHands.modelWrites == writes and gammaHands.skin == 5, "finishes sharing a model change only the skin")
networked = OTHER
draw(gamma)
check(gammaHands.model == OTHER and #created == 1, "a repaint changes the GAMMA hands model")
check(serverHandsKept(), "repaints never touch the player's hands entity")

local melee = weapon("cw_cotz_zona_knife", true)
draw(melee)
check(gammaHands.parent == engineViewModel, "non-CW GAMMA weapons bonemerge onto the engine viewmodel")
gamma.CW_VM = nil
draw(gamma)
check(gammaHands.parent == engineViewModel, "a CW gun without its custom viewmodel uses the engine one")
gamma.CW_VM = customViewModel

gamma.ViewModelFlip = true
draw(gamma)
check(gammaHands.drawnCull == MATERIAL_CULLMODE_CW and cullMode == MATERIAL_CULLMODE_CCW,
	"flipped viewmodels cull the GAMMA hands clockwise for the draw only")
gamma.ViewModelFlip = nil

local absent = "models/cotz/gamma/hands/loner_seva.mdl"
networked, missing[absent] = absent, true
draw(gamma)
check(gammaHands.model == DEFAULT and gammaHands.skin == 0, "a client without the suit's model keeps the sweater arms")

gammaHands.valid = false
networked = SUIT
check(not draw(gamma) and #created == 2 and proxy().model == SUIT, "removed GAMMA hands are created again")
check(serverHandsKept(), "the player's hands entity is never changed")

print("GAMMA hands: " .. checks .. " checks passed")
