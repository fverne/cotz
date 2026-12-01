ITEM.name = "Mycelia"
ITEM.model ="models/lostsignalproject/items/artefacts/kislushka.mdl"
ITEM.description = "A dark green lumpy rock, seemingly formed by a strong pressure."
ITEM.longdesc = "There seems to be a network of small tunnels going through it. Over time, a light green fuzzy coating grows on the surface of the rock. This mold-esque growth seems edible, and can be quite easily scraped off the surface and eaten. It is currently unknown if this fungus-like growth will spread to other surfaces than the artifact itself. Scientists are very interested in this artifact as an experimental food source."
ITEM.width = 1
ITEM.height = 1
ITEM.price = 14813
ITEM.flag = "A"
ITEM.rarity = 3
ITEM.baseweight = 1.500
ITEM.varweight  = 0.500

ITEM.useCooldown = 15 * 60

ITEM.functions.use = {
	name = "Eat",
    icon = "cotz/gamma_icons/artifact.png",
    sound = "stalkersound/inv_eat_mutant_food.mp3",
    OnRun = function(item)
        if(item:GetData("cooldown",0) < os.time())then
        	item:SetData("cooldown", os.time() + item.useCooldown )

            ix.chat.Send(item.player, "iteminternal", "scrapes some mold off their "..item.name.." and eats it.", false)

            local hunger = item.player:GetCharacter():GetData("hunger", 100)
			ix.util.PlayerPerformItemAction(item.player, item, "Scraping off mold and eating it...", 8, function(player)
                player:AddBuff("debuff_radiation", 10, { amount = 0.25 })
                player:SetHunger(hunger + 25)
            end)
        end

        return false
    end,
    OnCanRun = function(item)
        return !IsValid(item.entity) and item:GetData("cooldown",0) < os.time() and item.invID == item.player:GetCharacter():GetInventory():GetID()
    end
}

function ITEM:GetPropertyEffects()
	return {
		{buff = "debuff_radiation", duration = 10, amount = 0.25},
	}
end

function ITEM:GetIndividualProperties()
	return {
		{id = "cooldown", text = "Cooldown: " .. ix.itemProperties.Format("duration", self.useCooldown)},
	}
end