local PLUGIN = PLUGIN

local function spend(payments)
	for _, payment in ipairs(payments) do
		local remaining = payment.required
		for _, stack in ipairs(payment.stacks) do
			if remaining <= 0 then break end
			local taken = math.min(remaining, stack.units)
			if taken == stack.units then
				if stack.item:Remove() == false then return false end
			else
				stack.item:SetData("quantity", stack.units - taken)
			end
			remaining = remaining - taken
		end
	end

	return true
end

-- Combines two loose hides of the same kind into keptID; consumedID and the recipe's extras are spent.
function PLUGIN:CombineHides(client, target, keptID, consumedID)
	if type(keptID) ~= "number" or type(consumedID) ~= "number" or keptID == consumedID
		or not self:CanInteract(client, target) or not self:IsHideCrafter(target:GetDisplayName()) then return false end
	local now = CurTime()
	if now < (client.cotzTownNextAction or 0) then return false end
	client.cotzTownNextAction = now + self.settings.actionInterval

	local character = client:GetCharacter()
	local kept = self:GetCraftableHide(character, keptID)
	local consumed = self:GetCraftableHide(character, consumedID)
	if not kept or not consumed or kept.uniqueID ~= consumed.uniqueID then return false end
	local recipe = self:GetHideRecipe(kept.uniqueID)
	local price = recipe.price or 0
	if not character:HasMoney(price) then
		client:Notify("You need " .. ix.currency.Get(price) .. " to have these hides combined.")

		return false
	end
	local payments, missing = self:GatherHideCraftingItems(character, recipe, {[keptID] = true, [consumedID] = true})
	if not payments then
		client:Notify("You are missing " .. ix.item.list[missing].name .. " for this combination.")

		return false
	end

	local effectiveness = self:CombineHideEffectiveness(kept:GetData("hideEffectiveness"),
		consumed:GetData("hideEffectiveness"))
	-- Every input goes before the kept hide improves, so a failed removal cannot grant a free upgrade.
	if consumed:Remove() == false or not spend(payments) then return false end
	kept:SetData("hideEffectiveness", effectiveness)
	if price > 0 then
		character:TakeMoney(price)
		ix.economyStats.Record(character, "serviceSpent", price)
		ix.dialogue.notifyMoneyLost(client, ix.currency.Get(price))
	end
	character:UpdateWeight()
	character:Save()
	ix.dialogue.notifyItemGet(client, kept.name .. " (" .. effectiveness .. "%)")

	return true
end
