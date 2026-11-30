-- Placeholder item: nutrition awaits balancing. Price stays at 144% of the raw meat.
ITEM.name = "Seared Dark One"
ITEM.description = "A meal made from Dark One flesh, cooked in the zone."
ITEM.longdesc = "Searing turns the flesh an even grey and gives off very little smell. The taste is mild, which for some people is the worst part."

ITEM.model = "models/lostsignalproject/items/consumable/food_chimera.mdl"

ITEM.price = 3744
ITEM.width = 1
ITEM.height = 1

ITEM.WeightPerHunger = 0.120

ITEM.img = ix.util.GetMaterial("cotz/ui/icons/food_5.png")
ITEM.sound = "stalkersound/inv_eat_mutant_food.mp3"
ITEM.message = "eats a bit of their " .. ITEM.name .. "."

ITEM.blackScreenAction = function(item, player)
	player:AddBuff("debuff_radiation", 10, {amount = 20 / 20})
end

function ITEM:PopulateTooltipIndividual(tooltip)
	if not IsValid(self.entity) then
		ix.util.PropertyDesc(tooltip, "Mutant Meal", Color(0, 255, 0))
	end
end

function ITEM:GetPropertyEffects()
	return {{buff = "debuff_radiation", duration = 10, amount = 20 / 20}}
end
