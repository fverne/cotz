ITEM.name = "IMI Micro Uzi"
ITEM.description = "IMI Micro Uzi, chambered for 9x19mm."
ITEM.longdesc = "A boxy open-bolt design that feeds its magazine through the pistol grip."
ITEM.model = "models/cotz/gamma/world/w_uzi_micro.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_uzi_micro"
ITEM.weaponCategory = "primary"
ITEM.price = 3500
ITEM.width = 3
ITEM.height = 2

ITEM.bulletweight = 0.012
ITEM.unloadedweight = 3.2




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(1.59448, -150.63468, 0.39906),
	ang = Angle(0, 90, 0),
	fov = 6.638,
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
						["Model"] = "models/cotz/gamma/world/w_uzi_micro.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.388, -4.808, -3.876),
						["UniqueID"] = "2112329485",
						["Bone"] = "spine 2",
						["Name"] = "uzi_micro",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "182495131",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_uzi_micro@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2481583649",
	},
},
}
