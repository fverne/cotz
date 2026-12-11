ITEM.name = "PP-19 Bizon (9x19mm)"
ITEM.description = "PP-19 Bizon converted to fire 9x19mm ammunition."
ITEM.longdesc = "The conversion takes 9x19mm ammunition. Check the chambering before loading rounds intended for a standard PP-19 Bizon."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_bizon.mdl"

ITEM.price = 16000
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 2.36
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_bizon_9x19"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.62611, -273.87775, 2.24114),
	ang = Angle(0, 90, 0),
	fov = 6.200,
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
						["Model"] = "models/cotz/gamma/world/w_bizon.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.747, -5.546, -2.073),
						["UniqueID"] = "2453368610",
						["Bone"] = "spine 2",
						["Name"] = "bizon",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2863775107",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_bizon_9x19@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3951076805",
	},
},
}
