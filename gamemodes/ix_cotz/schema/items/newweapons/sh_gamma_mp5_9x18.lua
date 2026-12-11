ITEM.name = "MP5A3 (9x18mm)"
ITEM.description = "MP5A3 converted to fire 9x18mm ammunition."
ITEM.longdesc = "The conversion takes 9x18mm ammunition. Check the chambering before loading rounds intended for a standard MP5A3."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/mp5_tan/w_mp5_tan.mdl"

ITEM.price = 12750
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.7
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_mp5_9x18"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.15018, -204.8619, 0.41272),
	ang = Angle(0, 90, 0),
	fov = 8.319,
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
						["Model"] = "models/cotz/zona/mp5_tan/w_mp5_tan.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.923, -4.303, -4.229),
						["UniqueID"] = "2802851889",
						["Bone"] = "spine 2",
						["Name"] = "mp5_tan",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3270047823",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp5_9x18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4508559917",
	},
},
}
