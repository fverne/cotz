ITEM.name = "M60"
ITEM.description = "M60, chambered for 7.62x51mm."
ITEM.longdesc = "From a family of American general-purpose machine guns firing from a disintegrating belt of M13 links, the M60 has served with every branch of the U.S. military and its manufacture and continued upgrade for military and commercial purchase continues into the 21st century. Although replaced or supplemented in most roles by other designs, most notably the M240 machine gun, it remains a tried-and-true ammunition-eating, suppressive fire, anti-personnel weapon."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_m60.mdl"

ITEM.price = 55500
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 10.5
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_m60"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.28069, -201.52713, 3.41971),
	ang = Angle(0, 90, 0),
	fov = 13.108,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_m60.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.719, -7.498, -0.495),
						["UniqueID"] = "2202307026",
						["Bone"] = "spine 2",
						["Name"] = "m60",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3878523308",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_m60@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5261185998",
	},
},
}
