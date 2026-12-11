ITEM.name = "TOZ-34 \"Bizon\""
ITEM.description = "TOZ-34 \"Bizon\", chambered for 12 Gauge."
ITEM.longdesc = "Intended for professional and amateur hunting the TOZ-34 is an over/under shotgun. Though lacking in capacity, only 2 rounds, it compares well with high-grade shotguns due to its high accuracy of hits. The TOZ 34 was designed by N. I. Korovyakov and V. P. Ochnev in 1965. Affordable in price, with high damage output and its ability to unload both rounds instantly make it a popular weapon among rookies on the outskirts of the Zone. Especially useful against mutants thanks to its accuracy and stopping power. This model has a Leupold Mark 4 scope attached to it."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/toz34_mark4/w_toz34_mark4.mdl"

ITEM.price = 12000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_toz34_mark4"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(12.21366, -204.67747, 0.38182),
	ang = Angle(0, 90, 0),
	fov = 13.933,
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
						["Model"] = "models/cotz/zona/toz34_mark4/w_toz34_mark4.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.929, -4.357, -3.147),
						["UniqueID"] = "4253714069",
						["Bone"] = "spine 2",
						["Name"] = "toz34_mark4",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1768918763",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_toz34_mark4@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3075822729",
	},
},
}
