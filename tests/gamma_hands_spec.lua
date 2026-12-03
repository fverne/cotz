-- Run from the repository root: luatex --luaonly tests/gamma_hands_spec.lua
local checks = 0
local function check(value, message)
	checks = checks + 1
	assert(value, message)
end

local DEFAULT = "models/cotz/gamma/hands/pm_no_outfit.mdl"
local SUIT = "models/cotz/gamma/hands/military_berill.mdl"
local OTHER = "models/cotz/gamma/hands/freedom_wind.mdl"
local SLEEVES = "models/cotz/sleeves/a.mdl"

local hooks = {}
hook = {Add = function(name, _, callback) hooks[name] = callback end}
function IsValid(value) return value ~= nil end
local missing = {}
file = {Exists = function(path) return not missing[path] end}
dofile("lua/weapons/cw_cotz_gamma_pm/cl_hands.lua")

local hands = {model = SLEEVES, skin = 7, writes = 0}
function hands:GetModel() return self.model end
function hands:GetSkin() return self.skin end
function hands:SetSkin(skin) self.skin = skin end
function hands:SetModel(model)
	self.model = model
	self.writes = self.writes + 1
end
function hands:InvalidateBoneCache() end

local networked, networkedSkin = "", 0
local client = {
	GetHands = function() return hands end,
	GetNWString = function() return networked end,
	GetNWInt = function() return networkedSkin end,
}
local function weapon(class, flag)
	return {CotzGammaHands = flag, GetClass = function() return class end}
end
local gamma, listed, other = weapon("cw_cotz_gamma_ak", true), weapon("cw_cotz_gamma_pm"), weapon("cw_ak74")
local drawnSkin
local function draw(held)
	check(hooks.PreDrawPlayerHands(hands, nil, client, held) == nil, "the hook never blocks the hands from drawing")
	drawnSkin = hands.skin
	check(hooks.PostDrawPlayerHands(hands, nil, client, held) == nil, "the restore hook returns nothing")

	return hands.model
end

check(draw(other) == SLEEVES and hands.writes == 0, "other guns leave the suit hands alone")
check(draw(gamma) == DEFAULT, "an empty selection uses the sweater arms")
check(draw(other) == SLEEVES, "switching away restores the suit hands")

networked = SUIT
check(draw(listed) == SUIT, "listed GAMMA guns wear the suit's hands")
local writes = hands.writes
check(draw(gamma) == SUIT and hands.writes == writes, "unchanged hands are not set again")
networked = OTHER
check(draw(gamma) == OTHER, "a repaint while a GAMMA gun is held changes the hands")
check(draw(other) == SLEEVES, "the original suit hands survive a repaint")

networkedSkin = 3
draw(gamma)
check(drawnSkin == 3 and hands.skin == 7, "the GAMMA skin lasts only while the hands draw")
networkedSkin = 5
writes = hands.writes
draw(gamma)
check(drawnSkin == 5 and hands.writes == writes, "finishes sharing a model change only the skin")
-- The server repaints the suit hands to the number the GAMMA skin happens to use.
hands.skin = 5
draw(gamma)
draw(other)
check(drawnSkin == 5 and hands.skin == 5, "a repaint made while a GAMMA gun is held is kept")

hands.skin = 9
hooks.PreDrawPlayerHands(hands, nil, client, gamma)
draw(other)
check(hands.skin == 9, "a skipped restore is repaired on the next draw")

draw(gamma)
hands.model = "models/cotz/sleeves/b.mdl"
check(draw(gamma) == OTHER, "hands the server replaces are swapped again")
check(draw(other) == "models/cotz/sleeves/b.mdl", "the server's newest hands are restored")

draw(gamma)
hands.model = "models/cotz/sleeves/c.mdl"
check(draw(other) == "models/cotz/sleeves/c.mdl", "server hands set during a switch are kept")

local absent = "models/cotz/gamma/hands/loner_seva.mdl"
networked, missing[absent] = absent, true
check(draw(gamma) == DEFAULT and drawnSkin == 0, "a client without the suit's model keeps the sweater arms")

hooks.PreDrawPlayerHands(hands, nil, client, gamma)
hooks.PreDrawViewModel(nil, client, gamma)
check(hands.model == DEFAULT and hands.skin == 0, "the current GAMMA pass keeps its rig and skin")
hooks.PreDrawViewModel(nil, client, weapon("ix_hands"))
check(hands.model == "models/cotz/sleeves/c.mdl" and hands.skin == 9,
	"the standard rig and skin are restored before the engine draws ix_hands")

print("GAMMA hands: " .. checks .. " checks passed")
