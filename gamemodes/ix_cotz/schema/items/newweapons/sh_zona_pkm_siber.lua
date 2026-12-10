ITEM.name = "PKM"
ITEM.description = "PKM, chambered for 7.62x54MMR."
ITEM.longdesc = "The PK is a 7.62x54mm general-purpose machine gun designed in the Soviet Union and currently in production in Russia.\nThe original PK machine gun was introduced in 1961 and then the improved PKM in 1969 to replace the SGM and RP-46 machine guns in Soviet service.\nIt remains in use as a front-line infantry and vehicle-mounted weapon with Russia's armed forces.\nThe PK has been exported extensively and produced in several other countries under license."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/pkm_siber/w_pkm_siber.mdl"

ITEM.price = 50000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 7.5
ITEM.bulletweight = 0.036

ITEM.class = "cw_cotz_zona_pkm_siber"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.47914, -205.26513, -1.05536),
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/pkm_siber/w_pkm_siber.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.37, -3.846, -4.999),
						["UniqueID"] = "1228096790",
						["Bone"] = "spine 2",
						["Name"] = "pkm_siber",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4785556840",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_pkm_siber@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4083685130",
	},
},
}
