ITEM.name = "Arachno"
ITEM.model ="models/lostsignalproject/items/artefacts/black_angel.mdl"
ITEM.description = "A spindly artifact with many long, twisting 'legs'."
ITEM.longdesc = "The name 'Arachno' comes from its resemblance to a spider, as well as the fact that some of the ends of the legs are coated in a thin film of a venomous substance. This substance is a strong neuromuscular-blocking agent, able to completely paralyse a horse, let alone a man. There isn't much danger to stabbing yourself with it however, as the material is slightly brittle, and anything harder than bare skin will cause the venom-coated tendril to snap off rather than penetrate the skin."
ITEM.width = 1
ITEM.height = 1
ITEM.price = 19688
ITEM.flag = "A"
ITEM.rarity = 5
ITEM.baseweight = 1.800
ITEM.varweight  = 0.200

ITEM.leapHorizontalSpeed = 400
ITEM.leapVerticalSpeed = 350
ITEM.useCooldown = 4

ITEM.functions.use = {
	name = "Grasp",
    icon = "cotz/gamma_icons/artifact.png",
    sound = "physics/metal/chain_impact_soft2.wav",
    OnRun = function(item)
    	local player = item.player
    	local char = item.player:GetCharacter()
        if ( (item:GetData("cooldown",0) < os.time()) and item.player:IsOnGround() ) then
        	local iterator = 0
        	local pos = player:GetPos()

        	player:SetPos( pos + Vector(0,0,2) )
        	if player:IsStuck() then player:SetPos(pos) end
        	player:SetVelocity( player:EyeAngles():Forward()*Vector(item.leapHorizontalSpeed,item.leapHorizontalSpeed,0) + Vector(0,0,item.leapVerticalSpeed) - player:GetVelocity())
        	item:SetData("cooldown", os.time() + item.useCooldown )
        	char:SetData("jumppos", pos)
        end

        return false
    end,
    OnCanRun = function(item)
        return !IsValid(item.entity) and item.player:IsOnGround() and item:GetData("cooldown",0) < os.time() and item.invID == item.player:GetCharacter():GetInventory():GetID()
    end
}

function ITEM:GetIndividualProperties()
	return {
		{id = "use", text = "Use: Leap in the direction you are facing"},
		{id = "horizontalForce", text = "Horizontal force: "
			.. ix.itemProperties.Format("jumpSpeed", self.leapHorizontalSpeed), icon = "effect/movement"},
		{id = "verticalForce", text = "Vertical force: "
			.. ix.itemProperties.Format("jumpSpeed", self.leapVerticalSpeed), icon = "effect/movement"},
		{id = "cooldown", text = "Cooldown: " .. ix.itemProperties.Format("duration", self.useCooldown)},
	}
end
