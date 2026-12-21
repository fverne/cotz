ITEM.name = "Urchin"
ITEM.model ="models/nasca/etherealsrp_artifacts/urchin.mdl"
ITEM.description = "Spikey and brown artifact."
ITEM.longdesc = "An extremely spiky artifact, almost resembling a sea urchin, from which the name of the artifact comes from. There seems to be a hard lump at the very center of the spikes, much like the Thorn artifact. It also seems to absorb radiation from a bloodstream, when exposed to one. However, this procedure will severely hurt the user in the process."
ITEM.width = 1
ITEM.height = 1
ITEM.price = 14063
ITEM.JumpPower = 100
ITEM.flag = "A"
ITEM.rarity = 3
ITEM.baseweight = 0.750
ITEM.varweight  = 0.050

ITEM.contactDamage = 25
ITEM.radiationRemoved = 25
ITEM.applicationTime = 2

ITEM.functions.use = {
	name = "Stab Self",
    icon = "cotz/gamma_icons/artifact.png",
    sound = "physics/metal/chain_impact_soft2.wav",
    OnRun = function(item)
    	local TEMP_TargetDamage = DamageInfo()

		ix.util.PlayerPerformItemAction(item.player, item, "Stabbing self with Urchin", item.applicationTime, function(player)
            TEMP_TargetDamage:SetDamage(item.contactDamage)
			TEMP_TargetDamage:SetAttacker(player)
			TEMP_TargetDamage:SetDamageType(DMG_BULLET)
			TEMP_TargetDamage:SetDamageCustom(ix.suits.DAMAGE_NO_WEAR)
			TEMP_TargetDamage:SetInflictor(player)
			TEMP_TargetDamage:SetDamagePosition(player:GetPos())
			player:TakeDamageInfo(TEMP_TargetDamage)

			player:addRadiation(-item.radiationRemoved)
        end)

        return false
    end,
    OnCanRun = function(item)
        return !IsValid(item.entity) and item.invID == item.player:GetCharacter():GetInventory():GetID()
    end
}

function ITEM:GetIndividualProperties()
	return {
		{id = "radiationRemoval", text = "Radiation removal: "
			.. ix.itemProperties.Format("radiationAmount", -self.radiationRemoved)},
		{id = "contactDamage", text = "Treatment injury: " .. ix.itemProperties.Format("health", -self.contactDamage)},
		{id = "application", text = "Application time: " .. ix.itemProperties.Format("duration", self.applicationTime)},
	}
end
