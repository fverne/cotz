ITEM.name = "TOZ-34 (decorated)"
ITEM.description = "TOZ-34 (decorated), chambered for 12 Gauge."
ITEM.longdesc = "Intended for professional and amateur hunting the TOZ-34 is an over/under shotgun. Though lacking in capacity, only 2 rounds, it compares well with high-grade shotguns due to its high accuracy of hits. The TOZ 34 was designed by N. I. Korovyakov and V. P. Ochnev in 1965. Affordable in price, with high damage output and its ability to unload both rounds instantly make it a popular weapon among rookies on the outskirts of the Zone. Especially useful against mutants thanks to its accuracy and stopping power."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/toz34_decor/w_toz34_decor.mdl"

ITEM.price = 4400
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_toz34_decor"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.20136, -204.86011, -1.71378),
	ang = Angle(0, 90, 0),
	fov = 12.252,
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
						["Model"] = "models/cotz/zona/toz34_decor/w_toz34_decor.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.153, -4.229, -5.345),
						["UniqueID"] = "3875407073",
						["Bone"] = "spine 2",
						["Name"] = "toz34_decor",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2196966559",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_toz34_decor@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1288754941",
	},
},
}
