ITEM.name = "AK-103"
ITEM.description = "AK-103, chambered for 7.62x39mm."
ITEM.longdesc = "The AK-103 is an AK-100 derivative of the AK-74M chambered for the 7.62x39mm round. The rifle is designed with modern and composite materials to significantly reduce weight and improve accuracy."
ITEM.model = "models/cotz/gamma/world/w_ak103.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_ak103"
ITEM.weaponCategory = "primary"
ITEM.price = 25150
ITEM.width = 5
ITEM.height = 2

ITEM.bulletweight = 0.016
ITEM.unloadedweight = 3.7




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(7.41399, -238.88898, 0.54528),
	ang = Angle(0, 90, 0),
	fov = 9.872,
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
						["Model"] = "models/cotz/gamma/world/w_ak103.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.183, -5.105, -3.294),
						["UniqueID"] = "3040425392",
						["Bone"] = "spine 2",
						["Name"] = "ak103",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3258844454",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak103@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1530352796",
	},
},
}
