ITEM.name = "CAR-15 \"Administrator\""
ITEM.description = "CAR-15 \"Administrator\", chambered for 5.56x45mm."
ITEM.longdesc = "A CAR-15 with a scope mounted on its flat-top upper and a small reflex sight beside it."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_xm4_admin.mdl"

ITEM.price = 31500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.4
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_xm4_admin"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.75857, -228.17207, 3.0443),
	ang = Angle(0, 90, 0),
	fov = 12.033,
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
						["Model"] = "models/cotz/gamma/world/w_xm4_admin.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.483, -6.25, -1.574),
						["UniqueID"] = "4138690420",
						["Bone"] = "spine 2",
						["Name"] = "xm4_admin",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2462756618",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_xm4_admin@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1021080936",
	},
},
}
