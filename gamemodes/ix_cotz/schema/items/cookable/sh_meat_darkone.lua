-- Placeholder item: price, nutrition and weight await balancing.
ITEM.name = "Dark One Flesh"
ITEM.description = "Uncooked flesh from a Dark One."
ITEM.longdesc = "The flesh is lean, nearly bloodless and unsettlingly like a cut of nothing in particular. Even practised cooks tend to wrap it up quickly rather than look at it."

ITEM.model = "models/lostsignalproject/items/consumable/raw_chimera.mdl"

ITEM.price = 2600
ITEM.width = 1
ITEM.height = 1

ITEM.WeightPerHunger = 0.160
ITEM.BaseWeight = 1.200
ITEM.WeightPerLevel = 0.150

ITEM.meattier = 3
ITEM.meal = "meal_darkone"

ITEM.img = ix.util.GetMaterial("cotz/ui/icons/food_16.png")
ITEM.sound = "stalkersound/inv_eat_mutant_food.mp3"
ITEM.message = "eats a bit of their " .. ITEM.name .. "."

ITEM.blackScreenAction = function(item, player)
	player:AddBuff("debuff_radiation", 10, {amount = 60 / 20})
end

function ITEM:PopulateTooltipIndividual(tooltip)
	if not self.entity then
		ix.util.PropertyDesc(tooltip, "High Tier Mutant Meat", Color(0, 255, 0))
		ix.util.PropertyDesc(tooltip, "Toxic Food", Color(255, 0, 0))
	end
end

function ITEM:GetPropertyEffects()
	return {buff = "debuff_radiation", duration = 10, amount = 60 / 20}
end
