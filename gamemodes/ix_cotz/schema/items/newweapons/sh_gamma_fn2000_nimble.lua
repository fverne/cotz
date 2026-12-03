ITEM.name = "FN F2000 \"Competitor\""
ITEM.description = "FN F2000 \"Competitor\", chambered for 5.56x45mm."
ITEM.longdesc = "The rounded bullpup receiver houses a forward ejection chute."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_fn2000_nimble.mdl"

ITEM.price = 33000
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 3.8
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_fn2000_nimble"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.13731, -102.7343, 0.87858),
	ang = Angle(0, 90, 0),
	fov = 17.562,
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
						["Model"] = "models/cotz/gamma/world/w_fn2000_nimble.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(4.878, -4.971, -3.974),
						["UniqueID"] = "3182229699",
						["Bone"] = "spine 2",
						["Name"] = "fn2000_nimble",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2848202941",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_fn2000_nimble@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1944183519",
	},
},
}
