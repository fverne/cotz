ITEM.name = "M9 Bayonet"
ITEM.description = "M9 Bayonet, a melee weapon."
ITEM.longdesc = "The M9 bayonet has a saw back and a hole in the blade that pairs with its scabbard to cut wire."
ITEM.category = "GAMMA Weapons (Melee)"

ITEM.model = "models/cotz/gamma/world/w_knife5.mdl"

ITEM.price = 53950
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 1.15

ITEM.class = "cw_cotz_gamma_knife5"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 3
ITEM.isPoachKnife = true

ITEM.exRender = true
ITEM.iconCam = {
	pos = Vector(-2.53278, -203.4168, -0.19609),
	ang = Angle(0, 90, 0),
	fov = 3.308,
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
						["Angles"] = Angle(6.663, 15.271, -7.918),
						["Model"] = "models/cotz/gamma/world/w_knife5.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.675, -1.018, -4.744),
						["UniqueID"] = "3803987150",
						["Bone"] = "right thigh",
						["Name"] = "knife5",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2259997872",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_knife5@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1494159058",
	},
},
}
