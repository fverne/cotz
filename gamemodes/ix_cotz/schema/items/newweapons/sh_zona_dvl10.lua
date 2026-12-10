ITEM.name = "DVL-10 Urbana"
ITEM.description = "DVL-10 Urbana, chambered for 7.62x51MM."
ITEM.longdesc = "A modular, multi-purpose lightweight and compact rifle developed for special service and combat missions where exceptional modularity accuracy and range are required."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/dvl10/w_dvl10.mdl"

ITEM.price = 38500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 6
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_dvl10"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(18.33468, -208.01283, -3.96321),
	ang = Angle(0, 90, 0),
	fov = 13.050,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/dvl10/w_dvl10.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(23.456, -1.028, -6.86),
						["UniqueID"] = "3890956370",
						["Bone"] = "spine 2",
						["Name"] = "dvl10",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2080755756",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_dvl10@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1369444942",
	},
},
}
