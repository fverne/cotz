ITEM.name = "Ithaca M37 Defense"
ITEM.description = "Ithaca M37 Defense, chambered for 12 Gauge."
ITEM.longdesc = "The Ithaca's bottom-ejecting receiver feeds from an extended tube under a full-length barrel."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_ithacam37_mag.mdl"

ITEM.price = 13500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.78
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_ithacam37_mag"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.4037, -244.34428, 0.06007),
	ang = Angle(0, 90, 0),
	fov = 11.431,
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
						["Model"] = "models/cotz/gamma/world/w_ithacam37_mag.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.187, -5.732, -3.748),
						["UniqueID"] = "3522715031",
						["Bone"] = "spine 2",
						["Name"] = "ithacam37_mag",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3053565417",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ithacam37_mag@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1738764171",
	},
},
}
