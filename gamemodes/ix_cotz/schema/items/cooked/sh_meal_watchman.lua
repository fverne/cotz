-- Placeholder item: nutrition awaits balancing. Price stays at 144% of the raw meat.
ITEM.name = "Roasted Watchman"
ITEM.description = "A meal made from Watchman meat, cooked in the zone."
ITEM.longdesc = "Slow heat gets through the dense muscle and leaves a dark crust on the outside. It chews like old working dog and sits heavily afterwards."

ITEM.model = "models/lostsignalproject/items/consumable/meat_dog.mdl"

ITEM.price = 749
ITEM.width = 1
ITEM.height = 1

ITEM.WeightPerHunger = 0.120

ITEM.img = ix.util.GetMaterial("cotz/ui/icons/food_5.png")
ITEM.sound = "stalkersound/inv_eat_mutant_food.mp3"
ITEM.message = "eats a bit of their " .. ITEM.name .. "."

ITEM.blackScreenAction = function(item, player)
	player:AddBuff("debuff_radiation", 10, {amount = 10 / 20})
end

function ITEM:PopulateTooltipIndividual(tooltip)
	if not IsValid(self.entity) then
		ix.util.PropertyDesc(tooltip, "Mutant Meal", Color(0, 255, 0))
	end
end

function ITEM:GetPropertyEffects()
	return {{buff = "debuff_radiation", duration = 10, amount = 10 / 20}}
end
