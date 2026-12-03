ITEM.name = "OTs-4 Combat Knife"
ITEM.description = "OTs-4 Combat Knife, a melee weapon."
ITEM.longdesc = "A Russian combat knife with a long straight blade and a broad crossguard."
ITEM.category = "GAMMA Weapons (Melee)"

ITEM.model = "models/cotz/gamma/world/w_knife6.mdl"

ITEM.price = 53950
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 1.15

ITEM.class = "cw_cotz_gamma_knife6"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 4
ITEM.isPoachKnife = true

ITEM.exRender = true
ITEM.iconCam = {
	pos = Vector(-3.31157, -214.12203, -0.38722),
	ang = Angle(0, 90, 0),
	fov = 3.707,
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
						["Model"] = "models/cotz/gamma/world/w_knife6.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.459, -0.863, -4.635),
						["UniqueID"] = "3529781843",
						["Bone"] = "right thigh",
						["Name"] = "knife6",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3062684205",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_knife6@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1748445263",
	},
},
}
