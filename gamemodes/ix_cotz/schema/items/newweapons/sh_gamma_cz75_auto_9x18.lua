ITEM.name = "CZ-75 Automatic (9x18mm)"
ITEM.description = "CZ-75 Automatic converted to fire 9x18mm ammunition."
ITEM.longdesc = "The conversion takes 9x18mm ammunition. Check the chambering before loading rounds intended for a standard CZ-75 Automatic."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/cz75_auto/w_cz75_auto.mdl"

ITEM.price = 7500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.12
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_cz75_auto_9x18"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.05525, -204.76954, -0.87495),
	ang = Angle(0, 90, 0),
	fov = 4.222,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/cz75_auto/w_cz75_auto.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.539, 4.823, 3.441),
						["UniqueID"] = "4009558755",
						["Bone"] = "pelvis",
						["Name"] = "cz75_auto",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2599684765",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_cz75_auto_9x18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1154603263",
	},
},
}
