ITEM.name = "MSBS Grot C10A2 (TAN)"
ITEM.description = "MSBS Grot C10A2 (TAN), chambered for 5.56x45mm."
ITEM.longdesc = "The short Grot keeps the full receiver of the Polish rifle ahead of a compact handguard."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_grot_short_tan.mdl"

ITEM.price = 29000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.48
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_grot_short_tan"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.15985, -106.07953, 1.12812),
	ang = Angle(0, 90, 0),
	fov = 12.869,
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
						["Model"] = "models/cotz/gamma/world/w_grot_short_tan.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.851, -4.635, -3.399),
						["UniqueID"] = "2328396803",
						["Bone"] = "spine 2",
						["Name"] = "grot_short_tan",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3736177789",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_grot_short_tan@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5118318111",
	},
},
}
