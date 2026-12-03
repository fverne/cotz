ITEM.name = "PKM"
ITEM.description = "PKM, chambered for 7.62x54mmR."
ITEM.longdesc = "The PK is a 7.62x54mm general-purpose machine gun designed in the Soviet Union and currently in production in Russia.\nThe original PK machine gun was introduced in 1961 and then the improved PKM in 1969 to replace the SGM and RP-46 machine guns in Soviet service.\nIt remains in use as a front-line infantry and vehicle-mounted weapon with Russia's armed forces.\nThe PK has been exported extensively and produced in several other countries under license."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/w_pkm.mdl"

ITEM.price = 50000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 7.5
ITEM.bulletweight = 0.018

ITEM.class = "cw_cotz_gamma_pkm"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.83437, -231.55217, -0.06431),
	ang = Angle(0, 90, 0),
	fov = 12.845,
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
						["Model"] = "models/cotz/gamma/world/w_pkm.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.623, -5.232, -3.834),
						["UniqueID"] = "3517070996",
						["Bone"] = "spine 2",
						["Name"] = "pkm",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3050755818",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pkm@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1743588488",
	},
},
}
