ITEM.name = "SVT-40 (7.62x39mm)"
ITEM.description = "SVT-40 converted to fire 7.62x39mm ammunition."
ITEM.longdesc = "The conversion takes 7.62x39mm ammunition. Check the chambering before loading rounds intended for a standard SVT-40."
ITEM.category = "GAMMA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/svt40/w_svt40.mdl"

ITEM.price = 33000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.8
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_gamma_svt40_762x39"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(16.23862, -205.24156, -3.78678),
	ang = Angle(0, 90, 0),
	fov = 14.535,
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
						["Model"] = "models/cotz/zona/svt40/w_svt40.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(21.384, -3.823, -6.857),
						["UniqueID"] = "2952792855",
						["Bone"] = "spine 2",
						["Name"] = "svt40",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3556311913",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_svt40_762x39@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4459282699",
	},
},
}
