ITEM.name = "Saiga-12 \"Nerd\""
ITEM.description = "Saiga-12 \"Nerd\", chambered for 12 Gauge."
ITEM.longdesc = "Conceived for the Russian military and law enforcement market, with civilian applications ranging from hunting to self-defense and competition, the Vepr-12 is a multi-purpose, semi-automatic shotgun patterned after Kalashnikov rifles and built on the heavy RPK light machine gun receiver. With its fixed open port gas system, the Vepr-12 can effectively cycle a multitude of 12-gauge loads, making it a highly versatile semi-automatic shotgun."
ITEM.category = "GAMMA Weapons (Extra Ports)"

ITEM.model = "models/cotz/gamma/world/vepr.mdl"

ITEM.price = 23500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.4
ITEM.bulletweight = 0.031

ITEM.class = "cw_cotz_gamma_vepr"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.89593, -287.31916, -1.92505),
	ang = Angle(0, 90, 0),
	fov = 10.395,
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
						["Model"] = "models/cotz/gamma/world/vepr.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.74, -4.942, -2.833),
						["UniqueID"] = "2052982263",
						["Bone"] = "spine 2",
						["Name"] = "vepr",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4539485577",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vepr@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3224426475",
	},
},
}
