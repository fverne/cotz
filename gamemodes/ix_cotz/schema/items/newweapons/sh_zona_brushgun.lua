ITEM.name = "Brush Gun"
ITEM.description = "Brush Gun, chambered for .700 Nitro Express."
ITEM.longdesc = "Meant for patrolling the Mojave, but should be fine for the zone too."
ITEM.category = "ZONA Weapons (.700 Nitro Express)"

ITEM.model = "models/cotz/zona/brushgun/w_brushgun.mdl"

ITEM.price = 800000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.3
ITEM.bulletweight = 0.03

ITEM.class = "cw_cotz_zona_brushgun"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(17.38382, -217.13458, -6.75726),
	ang = Angle(0, 90, 0),
	fov = 15.245,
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
						["Model"] = "models/cotz/zona/brushgun/w_brushgun.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(22.719, 8.024, -9.927),
						["UniqueID"] = "5293589483",
						["Bone"] = "spine 2",
						["Name"] = "brushgun",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1332497301",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_brushgun@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2170198519",
	},
},
}
