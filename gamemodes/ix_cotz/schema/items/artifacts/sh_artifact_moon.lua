ITEM.name = "Moon"
ITEM.model ="models/lostsignalproject/items/artefacts/peas.mdl"
ITEM.description = "Your eyelids become heavy just by looking at it"
ITEM.longdesc = "This artifact is known for its ability to put those who gaze upon it under a weird sleep-like trance. Despite that, it is considered a safe to use artifact, since hypnotised stalkers focus on heading to their rest spot while still avoiding danger."
ITEM.width = 1
ITEM.height = 1
ITEM.price = 54375
ITEM.JumpPower = 900
ITEM.flag = "A"
ITEM.rarity = 5
ITEM.baseweight = 0.990
ITEM.varweight  = 0.220

ITEM.exRender = true

ITEM.iconCam = {
	pos = Vector(-200, 0, 0),
	ang = Angle(0, 0, 0),
	fov = 2.61
}



ITEM.functions.use = {
	name = "Gaze upon",
	icon = "cotz/gamma_icons/artifact.png",
	sound = "physics/metal/chain_impact_soft2.wav",
	OnRun = function(item)
		ix.util.UseTravelArtifact(item, item.player:GetCharacter():GetData("savedspawn"), "Looking at the Moon")

		return false
	end,
    OnCanRun = function(item)
        return !IsValid(item.entity) and item:GetData("cooldown",0) < os.time() and item.invID == item.player:GetCharacter():GetInventory():GetID()
    end
}

function ITEM:GetIndividualProperties()
	return {
		{id = "use", text = "Use: Travel to your saved spawn point"},
		{id = "application", text = "Travel time: " .. ix.itemProperties.Format("duration", 30)},
		{id = "cooldown", text = "Cooldown: " .. ix.itemProperties.Format("duration", 15 * 60)},
	}
end
