ITEM.name = "FAMAS"
ITEM.description = "A French bullpup rifle chambered in 5.56x45mm."
ITEM.longdesc = "The F1 feeds from a straight 25-round magazine. Its carry handle bridges the receiver and protects the sights."
ITEM.model = "models/cotz/gamma/world/w_famas3.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_famas3"
ITEM.weaponCategory = "primary"
ITEM.price = 23700
ITEM.width = 5
ITEM.height = 2

ITEM.bulletweight = 0.011333333
ITEM.unloadedweight = 3.61




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.03931, -193.92834, 2.15237),
	ang = Angle(0, 90, 0),
	fov = 10.563,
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
						["Model"] = "models/cotz/gamma/world/w_famas3.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.703, -5.002, -2.091),
						["UniqueID"] = "22896920",
						["Bone"] = "spine 2",
						["Name"] = "famas3",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1985630606",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_famas3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4015194164",
	},
},
}
