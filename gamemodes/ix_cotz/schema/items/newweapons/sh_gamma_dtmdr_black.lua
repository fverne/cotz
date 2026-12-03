ITEM.name = "Desert Tech MDR 7.62x51"
ITEM.description = "Desert Tech MDR 7.62x51, chambered for 7.62x51mm."
ITEM.longdesc = "A bullpup rifle with its magazine behind the grip and a long top rail."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_dtmdr_black.mdl"

ITEM.price = 40000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 4.12
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_dtmdr_black"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.20608, -254.1092, 2.08606),
	ang = Angle(0, 90, 0),
	fov = 6.868,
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
						["Model"] = "models/cotz/gamma/world/w_dtmdr_black.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(4.82, -5.605, -2.753),
						["UniqueID"] = "4316684301",
						["Bone"] = "spine 2",
						["Name"] = "dtmdr_black",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1697036403",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_dtmdr_black@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3145755153",
	},
},
}
