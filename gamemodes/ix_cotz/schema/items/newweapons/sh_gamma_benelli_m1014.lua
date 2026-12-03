ITEM.name = "M1014"
ITEM.description = "M1014, chambered for 12 Gauge."
ITEM.longdesc = "Two gas pistons cycle the M1014's bolt. A collapsible stock shortens the shotgun for carry, and the rear ghost ring gives a clear view of the front post."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_benelli_m1014.mdl"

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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_benelli_m1014.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.207, -4.983, -3.251),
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
