ITEM.name = "M14 EBR"
ITEM.description = "A selective-fire M14 rifle chambered in 7.62x51mm."
ITEM.longdesc = "The EBR chassis gives the M14 an adjustable stock and rail space for optics. Its steel action and chassis make this a substantial rifle to carry."
ITEM.model = "models/cotz/gamma/world/w_mk14.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_mk14"
ITEM.weaponCategory = "primary"
ITEM.price = 37500
ITEM.width = 5
ITEM.height = 1

ITEM.bulletweight = 0.025333333
ITEM.unloadedweight = 5.1




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(11.10366, -222.95126, 0.83379),
	ang = Angle(0, 90, 0),
	fov = 12.619,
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
						["Model"] = "models/cotz/gamma/world/w_mk14.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.842, -5.207, -2.731),
						["UniqueID"] = "3473242300",
						["Bone"] = "spine 2",
						["Name"] = "mk14",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3087157290",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mk14@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "554375568",
	},
},
}
