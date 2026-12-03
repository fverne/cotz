ITEM.name = "G36 [v_rwap]"
ITEM.description = "G36 [v_rwap], chambered for 5.56x45mm."
ITEM.longdesc = "The G36's carry handle houses its own optic, and a small red dot sits on top of it."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_g36v_rwap.mdl"

ITEM.price = 27500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.0
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_g36v_rwap"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.55729, -190.6778, 1.89377),
	ang = Angle(0, 90, 0),
	fov = 11.588,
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
						["Model"] = "models/cotz/gamma/world/w_g36v_rwap.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.154, -5.026, -2.365),
						["UniqueID"] = "1804040421",
						["Bone"] = "spine 2",
						["Name"] = "g36v_rwap",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4285702299",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_g36v_rwap@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3511968505",
	},
},
}
