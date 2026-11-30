-- Placeholder item: price, nutrition and weight await balancing.
ITEM.name = "Demon Meat"
ITEM.description = "Uncooked meat from a Demon."
ITEM.longdesc = "Most of the worthwhile meat sits across the chest, where the wings were driven from. The grain runs long and coarse, wound through with thick sinew."

ITEM.model = "models/lostsignalproject/items/consumable/raw_chimera.mdl"

ITEM.price = 1800
ITEM.width = 1
ITEM.height = 1

ITEM.WeightPerHunger = 0.160
ITEM.BaseWeight = 1.200
ITEM.WeightPerLevel = 0.150

ITEM.meattier = 3
ITEM.meal = "meal_demon"

ITEM.img = ix.util.GetMaterial("cotz/ui/icons/food_16.png")
ITEM.sound = "stalkersound/inv_eat_mutant_food.mp3"
ITEM.message = "eats a bit of their " .. ITEM.name .. "."

ITEM.blackScreenAction = function(item, player)
	player:AddBuff("debuff_radiation", 10, {amount = 45 / 20})
end

function ITEM:PopulateTooltipIndividual(tooltip)
	if not self.entity then
		ix.util.PropertyDesc(tooltip, "High Tier Mutant Meat", Color(0, 255, 0))
		ix.util.PropertyDesc(tooltip, "Toxic Food", Color(255, 0, 0))
	end
end

function ITEM:GetPropertyEffects()
	return {buff = "debuff_radiation", duration = 10, amount = 45 / 20}
end
