ITEM.name = "X95"
ITEM.description = "X95, chambered for 5.56x45MM."
ITEM.longdesc = "The Tavor X95 is a cutting-edge bullpup rifle designed by Israel Weapon Industries (IWI) to excel in modern combat scenarios. Compact yet powerful, it features a lightweight polymer chassis, a modular design for easy customization, and an ambidextrous layout to suit any operator. Chambered in popular calibers like 5.56 NATO, the X95 offers exceptional accuracy and reliability even in extreme environments. With its integrated Picatinny rails, ergonomic controls, and intuitive handling, the X95 is equally suited for close-quarters combat and mid-range engagements, making it a favored choice among military, law enforcement, and civilian users worldwide."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/tavorx95_j/w_tavorx95_j.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_tavorx95_j"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.11249, -204.87974, 0.11921),
	ang = Angle(0, 90, 0),
	fov = 8.370,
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
						["Model"] = "models/cotz/zona/tavorx95_j/w_tavorx95_j.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.836, -4.289, -3.846),
						["UniqueID"] = "2937300583",
						["Bone"] = "spine 2",
						["Name"] = "tavorx95_j",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3672010265",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_tavorx95_j@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4375229563",
	},
},
}
