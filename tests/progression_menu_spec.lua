-- Run from the repository root: luatex --luaonly tests/progression_menu_spec.lua
local checks = 0
local function check(value, message)
	checks = checks + 1
	assert(value, message)
end
SERVER, CLIENT = false, true
ix = {gui = {}, util = {Include = function() end}}
PLUGIN = {}
dofile("gamemodes/ix_cotz/plugins/progression/sh_plugin.lua")
local tabs = {tasks = function() end, squads = function() end, settings = function() end}
PLUGIN:CreateMenuButtons(tabs)
check(type(tabs.progression) == "function" and not PLUGIN.PopulateHelpMenu,
	"Progression registers in the main menu instead of the encyclopedia")

local npc, completed = "'Latch'", "eo20"
local character = {GetData = function() return {[completed] = true} end}
LocalPlayer = function() return {GetCharacter = function() return character end} end
ix.progression.definitions[completed] = {keyNpc = npc}
ix.progression.CanUseNPC = function() return true end
ix.progression.GetEarnedServiceText = function() return "" end
ix.progression.GetKnownActiveProgressions = function() return {} end
local active, blocker = {}, "Complete Riot Helmet with 'Spool' in Garbage to open Russian Operator Helmet (old)."
ix.progression.GetActiveProgressions = function() return active end
ix.townNPCs = {
	byName = {[npc] = {}},
	DescribeBlockedProgression = function() return blocker end,
}
local function noOp() end
local function renderCard()
	local card, labels
	local function makeControl()
		return setmetatable({Add = makeControl, SetText = function(_, value) labels[value] = true end},
			{__index = function() return noOp end})
	end
	labels = {}
	ix.cotzUI = {
		Scale = function(value) return value end,
		StyleEntry = function(entry) return entry end,
		StyleScroll = noOp,
		SetHeight = noOp,
		colors = {},
		Card = function()
			card = makeControl()
			card.Remove = function() card.removed = true end
			return card
		end,
	}
	tabs.progression(makeControl())

	return card.removed ~= true, labels
end
local shown, labels = renderCard()
check(shown and labels[blocker], "a known contact's card shows which request will unblock progression")
active = {"eo20/stock"}
shown, labels = renderCard()
check(shown and labels["Ask this contact about their next request."] and not labels[blocker],
	"the card prompts the player to discuss newly available work")

local panel
Vector = function() return {} end
DEFINE_BASECLASS = function() end
AccessorFunc = function() end
IsValid = function(value) return type(value) == "table" end
vgui = {Register = function(_, definition) panel = definition end}
local file = assert(io.open("gamemodes/ix_cotz/schema/derma/cl_menu.lua"))
local source = file:read("*a")
file:close()
source = source:gsub("/%*.-%*/", ""):gsub("//", "--")
source = source:gsub("!=", "~="):gsub("!", "not "):gsub("&&", "and"):gsub("||", "or")
assert(load(source, "@schema/cl_menu.lua"))()
SortedPairs = function(values)
	local names = {}
	for name in pairs(values) do names[#names + 1] = name end
	table.sort(names)
	local index = 0

	return function() index = index + 1 return names[index], values[names[index]] end
end
hook = {Run = function(_, result) for name, info in pairs(tabs) do result[name] = info end end}
local order = {}
local menu = {tabs = {buttons = {}}, buttons = {MoveToFront = function() end},
	guard = {MoveToBefore = function() end}, SetActiveSubpanel = function() end}
function menu:SetupTab(name)
	order[#order + 1] = name
	local button = {id = #order, SetSelected = function() end}
	self.tabs.buttons[#self.tabs.buttons + 1] = button

	return false, button
end
panel.PopulateTabs(menu)
check(table.concat(order, ",") == "settings,squads,tasks,progression",
	"Progression sits immediately after Tasks while other tabs retain their order")
print(string.format("PASS: %d progression menu checks", checks))
