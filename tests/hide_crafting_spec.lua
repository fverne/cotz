-- Run from the repository root: luatex --luaonly tests/hide_crafting_spec.lua
local base = "gamemodes/ix_cotz/plugins/townnpcs/"
local checks = 0
local function check(value, message)
	checks = checks + 1
	assert(value, message)
end

math.Clamp = function(value, minimum, maximum) return math.max(minimum, math.min(maximum, value)) end
math.Round = function(value) return math.floor(value + 0.5) end
local now = 100
CurTime = function() return now end
ix = {item = {list = {}}, currency = {Get = function(amount) return amount .. " RU" end}}
include = function(path) return dofile("lua/" .. path) end
dofile("gamemodes/ix_cotz/schema/libs/sh_weapontables.lua")
ix.armortables.attachments.hide_boar = {name = "Boar Hide"}
ix.armortables.attachments.hide_flesh = {name = "Flesh Hide"}
ix.item.list.hide_boar = {name = "Boar Hide"}
ix.item.list.hide_flesh = {name = "Flesh Hide"}
ix.item.list.value_glue_1 = {name = "Household Glue"}
ix.item.list.value_nuts = {name = "Nuts", quantity = 20}
local spent, notices = {}, {}
ix.economyStats = {Record = function(_, key, amount) spent[key] = (spent[key] or 0) + amount end}
ix.dialogue = {
	notifyItemGet = function(_, text) notices[#notices + 1] = text end,
	notifyMoneyLost = function() end,
}

PLUGIN = {byName = {["'Suture'"] = {}}, settings = {actionInterval = 0.25, interactionDistance = 192}}
dofile(base .. "libs/sh_hidecrafting.lua")
dofile(base .. "libs/sv_hidecrafting.lua")
dofile(base .. "definitions/sh_hidecrafting.lua")
local town = PLUGIN
town.CanInteract = function(_, _, target) return target.reachable end

check(town:CombineHideEffectiveness(50, 50) == 75, "two 50% hides make 75%")
check(town:CombineHideEffectiveness(25, 25) == 44, "two 25% hides round 43.75% to 44%")
check(town:CombineHideEffectiveness(nil, 50) == 60, "a legacy hide counts as 20%")
check(town:CombineHideEffectiveness(100, 10) == 100, "a full hide stays at 100%")
check(#town:ValidateHideCrafting() == 0, "the shipped configuration is valid")

town.hideCrafting = {
	npc = "'Suture'",
	default = {price = 0, items = {{item = "value_glue_1", quantity = 1}}},
	recipes = {hide_flesh = {price = 300, items = {{item = "value_nuts", quantity = 5}}}},
}
check(town:GetHideRecipe("hide_boar") == town.hideCrafting.default, "unlisted hides use the default recipe")
check(town:GetHideRecipe("value_glue_1") == nil, "non-hides have no recipe")
check(town:DescribeHideRecipe(town.hideCrafting.recipes.hide_flesh) == "5 x Nuts, 300 RU",
	"recipes describe extras and fee")

local function makeCharacter(money)
	local items = {}
	local inventory = {GetID = function() return 1 end, GetItems = function() return items end}
	local character = {money = money, saves = 0, items = items}
	function character:GetInventory() return inventory end
	function character:HasMoney(amount) return self.money >= amount end
	function character:TakeMoney(amount) self.money = self.money - amount end
	function character:UpdateWeight() end
	function character:Save() self.saves = self.saves + 1 end
	local client = {Notify = function(self, message) self.notice = message end}
	function client:GetCharacter() return character end

	return character, client
end

local function addItem(character, id, uniqueID, data, invID)
	local item = {uniqueID = uniqueID, name = ix.item.list[uniqueID].name, quantity = ix.item.list[uniqueID].quantity,
		invID = invID or 1, data = data or {}}
	function item:GetID() return id end
	function item:GetData(key, default)
		if self.data[key] == nil then return default end

		return self.data[key]
	end
	function item:SetData(key, value) self.data[key] = value end
	function item:Remove()
		character.items[id] = nil

		return true
	end
	character.items[id] = item

	return item
end

local suture = {reachable = true, GetDisplayName = function() return "'Suture'" end}
local other = {reachable = true, GetDisplayName = function() return "'Technut'" end}
local function combine(client, target, kept, consumed)
	now = now + 1

	return town:CombineHides(client, target, kept, consumed)
end

local character, client = makeCharacter(0)
local kept = addItem(character, 1, "hide_boar", {hideEffectiveness = 50})
addItem(character, 2, "hide_boar", {hideEffectiveness = 50})
check(not combine(client, suture, 1, 2) and character.items[2], "missing glue consumes nothing")
check(client.notice:find("Household Glue", 1, true), "the missing extra is named")
addItem(character, 3, "value_glue_1")
check(not combine(client, other, 1, 2) and character.items[3], "another contact cannot combine hides")
check(combine(client, suture, 1, 2), "two boar hides and glue combine")
check(kept.data.hideEffectiveness == 75 and not character.items[2] and not character.items[3],
	"the kept hide improves and the second hide and glue are spent")
check(notices[#notices] == "Boar Hide (75%)" and character.saves == 1, "the result is announced and saved")
check(not town:CombineHides(client, suture, 1, 2), "repeated requests cannot combine a spent hide")

character, client = makeCharacter(1000)
addItem(character, 1, "hide_flesh")
addItem(character, 2, "hide_boar")
addItem(character, 4, "value_nuts", {quantity = 20})
check(not combine(client, suture, 1, 2) and character.items[2], "different hides cannot combine")
check(not combine(client, suture, 1, 1), "a hide cannot combine with itself")
addItem(character, 3, "hide_flesh", {}, 2)
check(not combine(client, suture, 1, 3) and character.items[3], "hides outside the main inventory are ignored")
character.items[3].invID = 1
local partial = addItem(character, 5, "value_nuts", {quantity = 3})
check(combine(client, suture, 1, 3), "flesh hides use their own recipe")
check(not character.items[5] and character.items[4].data.quantity == 18, "partial stacks are spent before full ones")
check(character.money == 700 and spent.serviceSpent == 300, "the fee is taken and recorded")
check(character.items[1].data.hideEffectiveness == 36, "two legacy hides make 36%")
check(partial.data.quantity == 3, "a removed stack is not partially debited")

character, client = makeCharacter(100)
addItem(character, 1, "hide_flesh", {hideEffectiveness = 30})
addItem(character, 2, "hide_flesh", {hideEffectiveness = 30})
addItem(character, 3, "value_nuts", {quantity = 20})
check(not combine(client, suture, 1, 2) and character.items[2] and character.items[3].data.quantity == 20,
	"an unaffordable fee consumes nothing")
character.money = 1000
check(not combine(client, {reachable = false, GetDisplayName = suture.GetDisplayName}, 1, 2)
	and character.items[2], "distant or inaccessible contacts are rejected")

town.hideCrafting = {npc = "'Nobody'", default = {price = -1}, recipes = {value_glue_1 = {items = {{item = "x"}}}}}
check(#town:ValidateHideCrafting() == 4, "invalid contacts, fees, non-hide keys and items are reported")

print("PASS: " .. checks .. " hide crafting checks")
