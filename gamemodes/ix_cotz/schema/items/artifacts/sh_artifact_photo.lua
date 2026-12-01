ITEM.name = "Photo of a loved one"
ITEM.model ="models/lostsignalproject/items/misc/damaged_ammo.mdl"
ITEM.description = "A small photo."
ITEM.longdesc = "While looking like a regular small photo, with a picture of a loved one, rumour has it the photo changes depending on who holds it. Staring at it almost takes you home..."
ITEM.width = 1
ITEM.height = 1
ITEM.price = 1875
ITEM.JumpPower = 0
ITEM.flag = "A"
ITEM.rarity = 6

ITEM.baseweight = 0.020
ITEM.varweight  = 0.006

ITEM.img = ix.util.GetMaterial("propic/femstalkers/femstalker3")

function ITEM:PaintOver(item, w, h)
    surface.SetDrawColor(182, 182, 182)
    surface.DrawRect(0, 0, w, h)

    surface.SetMaterial(ix.util.GetMaterial(item:GetData("img", item.img)))
    surface.SetDrawColor(255, 255, 255)
    surface.DrawTexturedRect(2, 2, w-4, h-4)
    if item:GetData("cooldown",0) >= os.time() then
        draw.SimpleText(item:GetData("cooldown",0) - os.time() + 1, "stalkerregularinvfont", 3, h - 1, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_BOTTOM, 1, color_black)
    end
end

ITEM.functions.use = {
	name = "Stare",
    icon = "cotz/gamma_icons/read.png",
    sound = "",
	OnRun = function(item)
		local destination = {Vector(-7182.672852, -10445.850586, 4972.751465), Angle(), "rp_marsh_cs"}
		ix.util.UseTravelArtifact(item, destination, "Reminiscing")

		return false
	end,
    OnCanRun = function(item)
        return !IsValid(item.entity) and item:GetData("cooldown",0) < os.time() and item.invID == item.player:GetCharacter():GetInventory():GetID()
    end
}

function ITEM:GetIndividualProperties()
	return {
		{id = "use", text = "Use: Travel to the starting spawn point"},
		{id = "application", text = "Travel time: " .. ix.itemProperties.Format("duration", 30)},
		{id = "cooldown", text = "Cooldown: " .. ix.itemProperties.Format("duration", 15 * 60)},
	}
end
