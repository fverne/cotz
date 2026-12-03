ITEM.name = "MSBS Grot C16A2 (TAN)"
ITEM.description = "MSBS Grot C16A2 (TAN), chambered for 5.56x45mm."
ITEM.longdesc = "A Polish modular rifle with a polymer lower receiver and a long railed handguard."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_grot_tan.mdl"

ITEM.price = 29000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.01
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_grot_tan"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.43626, -119.49192, 1.12083),
	ang = Angle(0, 90, 0),
	fov = 13.740,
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
						["Model"] = "models/cotz/gamma/world/w_grot_tan.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.118, -4.355, -3.271),
						["UniqueID"] = "1871083343",
						["Bone"] = "spine 2",
						["Name"] = "grot_tan",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4755005233",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_grot_tan@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3310970195",
	},
},
}
