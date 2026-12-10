ITEM.name = "PP-91-01 \"Kedr-B\""
ITEM.description = "PP-91-01 \"Kedr-B\", chambered for 9x18MM."
ITEM.longdesc = "The Kedr submachine gun was developed in the early 1990s based on the experimental PP-71 designed by E. F. Dragunov, created in the 1970s for the Soviet Army. Since 1993, a new model designated Kedr (designed by Evgeny Dragunov) went into serial production and was primarily intended to arm special police units and internal troops of the Ministry of Internal Affairs of the Russian Federation. Based on the basic model, designers at the Izhevsk Mechanical Plant developed the PP-91-01 Kedr-B submachine gun with an integrated silencer. The silencer can be removed for ease of carrying."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/kedr/w_kedr.mdl"

ITEM.price = 6300
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 1.6
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_kedr"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-1.46675, -204.60434, -0.31911),
	ang = Angle(0, 90, 0),
	fov = 8.595,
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
						["Model"] = "models/cotz/zona/kedr/w_kedr.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.412, -4.622, -5.349),
						["UniqueID"] = "1931473121",
						["Bone"] = "spine 2",
						["Name"] = "kedr",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4686686367",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_kedr@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3379223293",
	},
},
}
