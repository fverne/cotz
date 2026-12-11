ITEM.name = "TOZ-106 M1 (12x76mm)"
ITEM.description = "TOZ-106 converted to fire 12x76mm ammunition."
ITEM.longdesc = "The conversion takes 12x76mm ammunition. Check the chambering before loading rounds intended for a standard TOZ-106."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_toz106_m1.mdl"

ITEM.price = 4000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 2.6
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_toz106_m1_12x76"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.02277, -266.80245, 0.28707),
	ang = Angle(0, 90, 0),
	fov = 12.081,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_toz106_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.814, -5.571, -3.796),
						["UniqueID"] = "2146329147",
						["Bone"] = "spine 2",
						["Name"] = "toz106_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2586560881",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_toz106_m1_12x76@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "992702169",
	},
},
}
