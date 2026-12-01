local PLUGIN = PLUGIN

local function itemUnits(item)
	local units = item:GetData("quantity", item.quantity or item.ammoAmount or 1)
	if type(units) ~= "number" or units ~= units or units <= 0 or units == math.huge then return 0 end

	return math.floor(units)
end

-- Diminishing returns: the second hide covers its share of what the first leaves, so 50% and 50% make 75%.
function PLUGIN:CombineHideEffectiveness(first, second)
	local remaining = (100 - ix.armortables.NormalizeHideEffectiveness(first))
		* (100 - ix.armortables.NormalizeHideEffectiveness(second)) / 100

	return ix.armortables.NormalizeHideEffectiveness(math.Round(100 - remaining))
end

function PLUGIN:IsHideCrafter(npc)
	return self.hideCrafting ~= nil and self.hideCrafting.npc == npc
end

function PLUGIN:GetHideRecipe(hideID)
	local config = self.hideCrafting
	if not config or not ix.armortables.IsHide(hideID) then return end

	return (config.recipes or {})[hideID] or config.default
end

-- A loose hide in the character's own inventory that a recipe covers.
function PLUGIN:GetCraftableHide(character, itemID)
	local inventory = character and character:GetInventory()
	local item = inventory and inventory:GetItems()[itemID]
	if not item or item.invID ~= inventory:GetID() or item:GetData("equip", false)
		or not self:GetHideRecipe(item.uniqueID) then return end

	return item
end

-- Returns the stacks paying for each extra item, or nil and the first item that is short.
-- The two hides being combined are excluded, so a recipe may also ask for a third hide.
function PLUGIN:GatherHideCraftingItems(character, recipe, excluded)
	local inventory = character:GetInventory()
	local payments = {}
	for _, requirement in ipairs(recipe.items or {}) do
		local stacks, available = {}, 0
		for id, item in pairs(inventory:GetItems()) do
			local units = itemUnits(item)
			if item.uniqueID == requirement.item and not excluded[id] and item.invID == inventory:GetID()
				and not item:GetData("equip", false) and units > 0 then
				stacks[#stacks + 1] = {item = item, units = units}
				available = available + units
			end
		end
		if available < requirement.quantity then return nil, requirement.item end
		-- Spend partial stacks first so full ones stay intact.
		table.sort(stacks, function(first, second)
			if first.units ~= second.units then return first.units < second.units end

			return first.item:GetID() < second.item:GetID()
		end)
		payments[#payments + 1] = {stacks = stacks, required = requirement.quantity}
	end

	return payments
end

function PLUGIN:DescribeHideRecipe(recipe)
	local parts = {}
	for _, requirement in ipairs(recipe.items or {}) do
		parts[#parts + 1] = requirement.quantity .. " x " .. ix.item.list[requirement.item].name
	end
	if (recipe.price or 0) > 0 then parts[#parts + 1] = ix.currency.Get(recipe.price) end

	return table.concat(parts, ", ")
end

function PLUGIN:ValidateHideCrafting()
	local errors = {}
	local config = self.hideCrafting
	if not config then return errors end
	local function report(message) errors[#errors + 1] = "hide crafting: " .. message end
	local function validateRecipe(name, recipe)
		if type(recipe) ~= "table" then report(name .. " is not a recipe table") return end
		local price = recipe.price or 0
		if type(price) ~= "number" or price < 0 or price % 1 ~= 0 then report(name .. " has an invalid price") end
		local seen = {}
		for _, requirement in ipairs(recipe.items or {}) do
			local quantity = requirement.quantity
			if not ix.item.list[requirement.item] or seen[requirement.item] or type(quantity) ~= "number"
				or quantity <= 0 or quantity % 1 ~= 0 then
				report(name .. " has an unknown, repeated or invalid item: " .. tostring(requirement.item))
			end
			seen[requirement.item] = true
		end
	end

	if not self.byName[config.npc] then report("unknown contact " .. tostring(config.npc)) end
	if config.default ~= nil then validateRecipe("default", config.default) end
	for hideID, recipe in pairs(config.recipes or {}) do
		if not ix.armortables.IsHide(hideID) then report(tostring(hideID) .. " is not a hide") end
		validateRecipe(tostring(hideID), recipe)
	end

	return errors
end
