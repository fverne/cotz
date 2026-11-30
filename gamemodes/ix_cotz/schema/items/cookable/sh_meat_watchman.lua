-- Placeholder item: price, nutrition and weight await balancing.
ITEM.name = "Watchman Meat"
ITEM.description = "Uncooked meat from a Watchman."
ITEM.longdesc = "The haunch meat is deep red and close-grained, with hardly any fat on it. Stray hairs cling to every cut surface and have to be picked off one at a time."

ITEM.model = "models/lostsignalproject/items/consumable/raw_dog.mdl"

ITEM.price = 520
ITEM.width = 1
ITEM.height = 1

ITEM.WeightPerHunger = 0.160
ITEM.BaseWeight = 1.200
ITEM.WeightPerLevel = 0.150

ITEM.meattier = 2
ITEM.meal = "meal_watchman"

ITEM.img = ix.util.GetMaterial("cotz/ui/icons/food_16.png")
ITEM.sound = "stalkersound/inv_eat_mutant_food.mp3"
ITEM.message = "eats a bit of their " .. ITEM.name .. "."

ITEM.blackScreenAction = function(item, player)
	player:AddBuff("debuff_radiation", 10, {amount = 30 / 20})
end

function ITEM:PopulateTooltipIndividual(tooltip)
	if not self.entity then
		ix.util.PropertyDesc(tooltip, "Medium Tier Mutant Meat", Color(0, 255, 0))
		ix.util.PropertyDesc(tooltip, "Toxic Food", Color(255, 0, 0))
	end
end

function ITEM:GetPropertyEffects()
	return {buff = "debuff_radiation", duration = 10, amount = 30 / 20}
end
