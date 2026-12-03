ITEM.name = "G3A3"
ITEM.description= "A battle rifle that fires 7.62x51mm rounds."
ITEM.longdesc = "The G3 was Germany's response to the more expensive FAL rifle, based on the CETME design.\nWhile made out of mostly plastic furniture, the rifle remains a heavy but reliable choice."
ITEM.model = "models/cotz/gamma/world/w_g3.mdl"
ITEM.exRender = true
ITEM.class = "cw_g3a3"
ITEM.weaponCategory = "primary"
ITEM.width = 6
ITEM.price = 34250
ITEM.height = 2

ITEM.bulletweight = 0.025333333
ITEM.unloadedweight = 4.38




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(7.35541, -189.15543, 2.00416),
	ang = Angle(0, 90, 0),
	fov = 13.034,
}

ITEM.pacData = {
[1] = {
	["children"] = {
		[1] = {
			["children"] = {
				[1] = {
					["children"] = {
					},
					["self"] = {
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_g3.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.016, -4.998, -1.844),
						["UniqueID"] = "3832904045",
						["Bone"] = "spine 2",
						["Name"] = "g3",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2473740795",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_g3a3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "175839297",
	},
},
}
