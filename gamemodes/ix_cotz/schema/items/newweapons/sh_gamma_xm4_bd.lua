ITEM.name = "CAR-15 \"Blood Diamond\""
ITEM.description = "CAR-15 \"Blood Diamond\", chambered for 5.56x45mm."
ITEM.longdesc = "A short CAR-15 carbine with a reflex sight fixed on its flat-top upper."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_xm4_bd.mdl"

ITEM.price = 31500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.94
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_xm4_bd"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.08232, -149.19903, 2.26675),
	ang = Angle(0, 90, 0),
	fov = 11.746,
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
						["Model"] = "models/cotz/gamma/world/w_xm4_bd.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.644, -4.785, -2.162),
						["UniqueID"] = "1073055144",
						["Bone"] = "spine 2",
						["Name"] = "xm4_bd",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4898721238",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_xm4_bd@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4188690356",
	},
},
}
