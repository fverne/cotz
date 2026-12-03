ITEM.name = "M1014"
ITEM.description = "M1014, chambered for 12 Gauge."
ITEM.longdesc = "An inertia-driven semi-automatic with a collapsible stock and ghost-ring sights along the rail."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/benelli_m1014.mdl"

ITEM.price = 11500
ITEM.width = 4
ITEM.height = 1
ITEM.unloadedweight = 4.13
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_benelli_m1014"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.50634, -226.26366, 0.89719),
	ang = Angle(0, 90, 0),
	fov = 10.429,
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
						["Model"] = "models/cotz/gamma/world/benelli_m1014.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.251, -5.045, -3.011),
						["UniqueID"] = "1301266618",
						["Bone"] = "spine 2",
						["Name"] = "benelli_m1014",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5258238148",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_benelli_m1014@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3879504550",
	},
},
}
