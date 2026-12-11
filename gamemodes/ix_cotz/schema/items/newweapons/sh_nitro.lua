ITEM.name = "TOZ-34 (decorated) (.700 Nitro Express)"
ITEM.description = "TOZ-34 (decorated) converted to fire .700 Nitro Express ammunition."
ITEM.longdesc = "The conversion takes .700 Nitro Express ammunition. Check the chambering before loading rounds intended for a standard TOZ-34 (decorated)."
ITEM.category = "ZONA Weapons (.700 Nitro Express)"

ITEM.model = "models/cotz/zona/toz34_decor/w_toz34_decor.mdl"

ITEM.price = 800000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.12

ITEM.class = "cw_cotz_zona_toz34_decor_700nitro"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.20136, -204.86011, -1.71378),
	ang = Angle(0, 90, 0),
	fov = 12.774,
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
						["Model"] = "models/cotz/zona/toz34_decor/w_toz34_decor.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.153, -4.229, -5.345),
						["UniqueID"] = "541556491",
						["Bone"] = "spine 2",
						["Name"] = "toz34_decor",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1463832477",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_toz34_decor_700nitro@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3460898343",
	},
},
}
