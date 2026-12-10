ITEM.name = "DVL-10 Saboteur"
ITEM.description = "DVL-10 Saboteur, chambered for .338 Lapua."
ITEM.longdesc = "DVL-10 is a lightweight, compact, and silenced rifle in proprietary and current military subsonic calibers and has been developed for special service and combat missions where exceptional accuracy and range are needed."
ITEM.category = "ZONA Weapons (.338 Lapua)"

ITEM.model = "models/cotz/zona/dvl10_m1/w_dvl10_m1.mdl"

ITEM.price = 65000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 5.7
ITEM.bulletweight = 0.042

ITEM.class = "cw_cotz_zona_dvl10_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(21.10999, -208.01283, -3.96321),
	ang = Angle(0, 90, 0),
	fov = 11.384,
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
						["Model"] = "models/cotz/zona/dvl10_m1/w_dvl10_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(26.215, -0.992, -6.554),
						["UniqueID"] = "3649602110",
						["Bone"] = "spine 2",
						["Name"] = "dvl10_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2909899328",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_dvl10_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1666406434",
	},
},
}
