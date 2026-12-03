ITEM.name = "DVL-10 M2 Urbana"
ITEM.description = "DVL-10 M2 Urbana, chambered for 7.62x51mm."
ITEM.longdesc = "A modular, multi-purpose lightweight and compact rifle developed for special service and combat missions where exceptional modularity accuracy and range are required."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_dvl10.mdl"

ITEM.price = 38500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 6.0
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_dvl10"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.68789, -183.74581, 1.66193),
	ang = Angle(0, 90, 0),
	fov = 14.522,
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
						["Model"] = "models/cotz/gamma/world/w_dvl10.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.278, -4.375, -2.152),
						["UniqueID"] = "4435337647",
						["Bone"] = "spine 2",
						["Name"] = "dvl10",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1553152465",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_dvl10@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2989550515",
	},
},
}
