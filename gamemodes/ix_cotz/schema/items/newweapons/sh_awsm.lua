ITEM.name = "Accuracy International AWSM"
ITEM.description = "A British bolt-action precision rifle chambered in .338 Lapua."
ITEM.longdesc = "The AWSM uses a rigid chassis to support a heavy barrel. An adjustable cheekpiece aligns the shooter behind the scope."
ITEM.model = "models/cotz/gamma/world/w_l96a1m.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_l96a1m"
ITEM.weaponCategory = "primary"
ITEM.width = 6
ITEM.price = 65000
ITEM.height = 2


ITEM.bulletweight = 0.017
ITEM.unloadedweight = 6.8




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(10.3536, -198.85518, 3.59775),
	ang = Angle(0, 90, 0),
	fov = 14.152,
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
						["Model"] = "models/cotz/gamma/world/w_l96a1m.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.885, -4.606, -0.039),
						["UniqueID"] = "1005758942",
						["Bone"] = "spine 2",
						["Name"] = "l96a1m",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1291163976",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_l96a1m@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3590113522",
	},
},
}
