ITEM.name = "TOZ-106"
ITEM.description = "TOZ-106, chambered for 20x70MM."
ITEM.longdesc = "The folding stock wraps underneath the action. Its four-round magazine holds two more shells than the standard model."
ITEM.category = "ZONA Weapons (20 Gauge)"

ITEM.model = "models/cotz/zona/toz106_m1/w_toz106_m1.mdl"

ITEM.price = 5800
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 2.5
ITEM.bulletweight = 0.035

ITEM.class = "cw_cotz_zona_toz106_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.80588, -204.83302, -1.41578),
	ang = Angle(0, 90, 0),
	fov = 10.576,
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
						["Model"] = "models/cotz/zona/toz106_m1/w_toz106_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.771, -4.346, -5.863),
						["UniqueID"] = "4901914885",
						["Bone"] = "spine 2",
						["Name"] = "toz106_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1078186363",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_toz106_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2388792089",
	},
},
}
