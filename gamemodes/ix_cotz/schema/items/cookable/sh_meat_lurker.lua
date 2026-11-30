-- Placeholder item: price, nutrition and weight await balancing.
ITEM.name = "Lurker Meat"
ITEM.description = "Uncooked meat from a Lurker."
ITEM.longdesc = "Small, pale cuts with a damp earthy smell. There is little on the bone, and most of it comes from the shoulders that did the digging."

ITEM.model = "models/lostsignalproject/items/consumable/raw_tushkano.mdl"

ITEM.price = 280
ITEM.width = 1
ITEM.height = 1

ITEM.WeightPerHunger = 0.160
ITEM.BaseWeight = 1.200
ITEM.WeightPerLevel = 0.150

ITEM.meattier = 1
ITEM.meal = "meal_lurker"

ITEM.img = ix.util.GetMaterial("cotz/ui/icons/food_16.png")
ITEM.sound = "stalkersound/inv_eat_mutant_food.mp3"
ITEM.message = "eats a bit of their " .. ITEM.name .. "."

ITEM.blackScreenAction = function(item, player)
	player:AddBuff("debuff_radiation", 10, {amount = 24 / 20})
end

function ITEM:PopulateTooltipIndividual(tooltip)
	if not self.entity then
		ix.util.PropertyDesc(tooltip, "Low Tier Mutant Meat", Color(0, 255, 0))
		ix.util.PropertyDesc(tooltip, "Toxic Food", Color(255, 0, 0))
	end
end

function ITEM:GetPropertyEffects()
	return {buff = "debuff_radiation", duration = 10, amount = 24 / 20}
end
