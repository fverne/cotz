ITEM.name = "M79"
ITEM.description = "M79, chambered for 40MM."
ITEM.longdesc = "The M79 grenade launcher is a single shot, shoulder-fired, break-action grenade launcher that fires a 40x46mm grenade, which uses what the US Army calls the High-Low Propulsion System to keep recoil low. First appeared during the Vietnam War."
ITEM.category = "ZONA Weapons (40MM)"

ITEM.model = "models/cotz/zona/m79/w_m79.mdl"

ITEM.price = 54000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 2.7
ITEM.bulletweight = 0.2

ITEM.class = "cw_cotz_zona_m79"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.52635, -204.99611, 2.77995),
	ang = Angle(0, 90, 0),
	fov = 9.358,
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
						["Model"] = "models/cotz/zona/m79/w_m79.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.015, -4.079, -1.507),
						["UniqueID"] = "1550820456",
						["Bone"] = "spine 2",
						["Name"] = "m79",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4438256662",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m79@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3592205940",
	},
},
}
