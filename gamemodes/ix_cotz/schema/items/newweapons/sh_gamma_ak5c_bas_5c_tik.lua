ITEM.name = "AK 5C \"ISG Special\""
ITEM.description = "AK 5C \"ISG Special\", chambered for 5.56x45mm."
ITEM.longdesc = "A version of the FN FNC assault rifle made for the Swedish Armed Forces and modified to adapt to the partially subarctic Swedish climate. The AK 5C is the modernized version of the original AK 5 with improvements including a new rail system, iron sights and bolt catch. This model has been extensively modified."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_ak5c_bas_5c_tik.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.700
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_ak5c_bas_5c_tik"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.4269, -326.2524, 2.52185),
	ang = Angle(0, 90, 0),
	fov = 6.407,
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
						["Model"] = "models/cotz/gamma/world/w_ak5c_bas_5c_tik.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.988, -6.426, -2.057),
						["UniqueID"] = "4597759039",
						["Bone"] = "spine 2",
						["Name"] = "ak5c_bas_5c_tik",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1977930817",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak5c_bas_5c_tik@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2814316067",
	},
},
}
